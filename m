From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Fri, 01 Sep 2017 11:22:26 +0000
Message-ID: <25426.c326556445@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-326556445
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so i updated this. It's a setup we use in one of our compute clusters on hetzner. It's still untested on master, but I will update tests in following days, as we need to update our cluster too, and i need to make sure it will work after update. In our setup everything we need(and we are quite power-kubernetes user) works:

- Basic kubernetes setup(everything seems to work)
- Flannel networking with CNI
- RBAC auth, with kube-apiserver and kubelet rbac authenticated
- Addon manager
- DNS as addon
- Kubernetes dashboard as addon

This is nixos config we currently are using. It's a single master kubernetes, single etcd node cluster with flannel networking, with RBAC auth. It's deployed with nixops.
```
    networking = {
      domain = "myawesomecluster.cluster.yourdomain.net";

      firewall = {
        allowedTCPPorts = [
          10250 # kubelet
          2379 2380  # etcd
          443 # kubernetes apiserver
        ];
        trustedInterfaces = ["docker0"];

        # allow any traffic from all of the nodes in the cluster
        extraCommands = lib.concatMapStrings  (node: ''
          iptables -A INPUT -s ${node.config.networking.publicIPv4} -j ACCEPT
        '') (lib.attrValues nodes);
      };
    };

    services.kubernetes = {
      featureGates = ["AllAlpha"];

      caFile = "/var/lib/kubernetes/certs/ca.pem";
      verbose = true;

      apiserver = {
        tlsCertFile = "/var/lib/kubernetes/certs/kube-apiserver.pem";
        tlsKeyFile = "/var/lib/kubernetes/certs/kube-apiserver-key.pem";
        kubeletClientCertFile = "/var/lib/kubernetes/certs/kubelet-client.pem";
        kubeletClientKeyFile = "/var/lib/kubernetes/certs/kubelet-client-key.pem";
        serviceAccountKeyFile = "/var/lib/kubernetes/certs/kube-service-accounts.pem";
      };
      etcd = {
        servers = ["https://etcd.${config.networking.domain}:2379"];
        certFile = "/var/lib/kubernetes/certs/etcd-client.pem";
        keyFile = "/var/lib/kubernetes/certs/etcd-client-key.pem";
      };
      kubeconfig = {
        server = "https://api.${config.networking.domain}";
      };
      kubelet = {
        tlsCertFile = "/var/lib/kubernetes/certs/kubelet.pem";
        tlsKeyFile = "/var/lib/kubernetes/certs/kubelet-key.pem";
        hostname = "${config.networking.hostName}.${config.networking.domain}";
        kubeconfig = {
          certFile = "/var/lib/kubernetes/certs/apiserver-client-kubelet.pem";
          keyFile = "/var/lib/kubernetes/certs/apiserver-client-kubelet-key.pem";
        };
      };
      controllerManager = {
        serviceAccountKeyFile = "/var/lib/kubernetes/certs/kube-service-accounts-key.pem";
        kubeconfig = {
          certFile = "/var/lib/kubernetes/certs/apiserver-client-kube-controller-manager.pem";
          keyFile = "/var/lib/kubernetes/certs/apiserver-client-kube-controller-manager-key.pem";
        };
      };
      scheduler = {
        kubeconfig = {
          certFile = "/var/lib/kubernetes/certs/apiserver-client-kube-scheduler.pem";
          keyFile = "/var/lib/kubernetes/certs/apiserver-client-kube-scheduler-key.pem";
        };
      };
      proxy = {
        kubeconfig = {
          certFile = "/var/lib/kubernetes/certs/apiserver-client-kube-proxy.pem";
          keyFile = "/var/lib/kubernetes/certs/apiserver-client-kube-proxy-key.pem";
        };
      };
      flannel.enable = true;
      addons.dashboard.enable = true;
    };
```
On master node set:
```
services.kubernetes.roles = ["node" "master"];
```
and on worker node:
```
services.kubernetes.roles = ["node"];
```
This is how we generate certs:
```
{
  pkgs ? import <nixpkgs> {},
  internalDomain ? "cloud.yourdomain.net",
  externalDomain ? "myawesomecluster.cluster.yourdomain.net",
  serviceClusterIp ? "10.0.0.1"
}:
let
  runWithCFSSL = name: cmd:
    builtins.fromJSON (builtins.readFile (
      pkgs.runCommand "${name}-cfss.json" {
        buildInputs = [ pkgs.cfssl ];
      } "cfssl ${cmd} > $out"
    ));

  writeCFSSL = content:
    pkgs.runCommand content.name {
      buildInputs = [ pkgs.cfssl ];
    } ''
      mkdir -p $out
      cd $out
      cat ${writeFile content} | cfssljson -bare ${content.name}
    '';

  noCSR = content: pkgs.lib.filterAttrs (n: v: n != "csr") content;
  noKey = content: pkgs.lib.filterAttrs (n: v: n != "key") content;

  writeFile = content: pkgs.writeText "content" (
    if pkgs.lib.isAttrs content then builtins.toJSON content
    else toString content
  );

  createServingCertKey = { ca, cn, hosts? [], size ? 2048, name ? cn }:
    noCSR (
      (runWithCFSSL name "gencert -ca=${writeFile ca.cert} -ca-key=${writeFile ca.key} -profile=server -config=${writeFile ca.config} ${writeFile {
        CN = cn;
        hosts = hosts;
        key = { algo = "rsa"; inherit size; };
      }}") // { inherit name; }
    );

  createClientCertKey = { ca, cn, groups ? [], size ? 2048, name ? cn }:
    noCSR (
      (runWithCFSSL name "gencert -ca=${writeFile ca.cert} -ca-key=${writeFile ca.key} -profile=client -config=${writeFile ca.config} ${writeFile {
        CN = cn;
        names = map (group: {O = group;}) groups;
        hosts = [""];
        key = { algo = "rsa"; inherit size; };
      }}") // { inherit name; }
    );

  createSigningCertKey = { C ? "xx", ST ? "x", L ? "x", O ? "x", OU ? "x", CN ? "ca", emailAddress ? "x", expiry ? "43800h", size ? 2048, name ? CN }:
    (noCSR (runWithCFSSL CN "genkey -initca ${writeFile {
      key = { algo = "rsa"; inherit size; };
      names = [{ inherit C ST L O OU CN emailAddress; }];
    }}")) // {
      inherit name;
      config.signing = {
        default.expiry = expiry;
        profiles = {
          server = {
            inherit expiry;
            usages = [
              "signing"
              "key encipherment"
              "server auth"
            ];
          };
          client = {
            inherit expiry;
            usages = [
              "signing"
              "key encipherment"
              "client auth"
            ];
          };
          peer = {
            inherit expiry;
            usages = [
              "signing"
              "key encipherment"
              "server auth"
              "client auth"
            ];
          };
        };
      };
    };

  ca = createSigningCertKey {};

  kube-apiserver = createServingCertKey {
    inherit ca;
    cn = "kube-apiserver";
    hosts = ["kubernetes.default" "kubernetes.default.svc" "localhost" "api.${externalDomain}" serviceClusterIp];
  };

  kubelet = createServingCertKey {
    inherit ca;
    cn = "kubelet";
    hosts = ["*.${externalDomain}"];
  };

  service-accounts = createServingCertKey {
    inherit ca;
    cn = "kube-service-accounts";
  };

  etcd = createServingCertKey {
    inherit ca;
    cn = "etcd";
    hosts = ["etcd.${externalDomain}"];
  };

  etcd-client = createClientCertKey {
    inherit ca;
    cn = "etcd-client";
  };

  kubelet-client = createClientCertKey {
    inherit ca;
    cn = "kubelet-client";
    groups = ["system:masters"];
  };

  apiserver-client = {
    kubelet = createClientCertKey {
      inherit ca;
      cn = "apiserver-client-kubelet";
      groups = ["system:nodes"];
    };

    kube-proxy = createClientCertKey {
      inherit ca;
      name = "apiserver-client-kube-proxy";
      cn = "system:kube-proxy";
      groups = ["system:kube-proxy" "system:nodes"];
    };

    kube-controller-manager = createClientCertKey {
      inherit ca;
      name = "apiserver-client-kube-controller-manager";
      cn = "system:kube-controller-manager";
      groups = ["system:masters"];
    };

    kube-scheduler = createClientCertKey {
      inherit ca;
      name = "apiserver-client-kube-scheduler";
      cn = "system:kube-scheduler";
      groups = ["system:kube-scheduler"];
    };

    admin = createClientCertKey {
      inherit ca;
      cn = "admin";
      groups = ["system:masters"];
    };
  };
in {
  master = pkgs.buildEnv {
    name = "master-keys";
    paths = [
      (writeCFSSL (noKey ca))
      (writeCFSSL kube-apiserver)
      (writeCFSSL kubelet-client)
      (writeCFSSL apiserver-client.kube-controller-manager)
      (writeCFSSL apiserver-client.kube-scheduler)
      (writeCFSSL service-accounts)
      (writeCFSSL etcd)
    ];
  };

  worker = pkgs.buildEnv {
    name = "worker-keys";
    paths = [
      (writeCFSSL (noKey ca))
      (writeCFSSL kubelet)
      (writeCFSSL apiserver-client.kubelet)
      (writeCFSSL apiserver-client.kube-proxy)
      (writeCFSSL etcd-client)
    ];
  };

  admin = writeCFSSL apiserver-client.admin;
}
```
Make sure to generate certs on encrypted partition out of your main nix store(for example use proot) if you will use them on a production cluster.
