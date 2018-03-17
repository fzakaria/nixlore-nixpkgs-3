From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: nixos/kubernetes: Fix tests on Hydra and OfBorg
Date: Sat, 17 Mar 2018 04:25:53 +0000
Message-ID: <37199.c373893411@nixpkgs.nixlore.dev>
In-Reply-To: <37199@nixpkgs.nixlore.dev>
References: <37199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37199#issuecomment-373893411
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so this is a problem. Early in the logs:
```
machine1# [   28.301180] kubelet-bootstrap-start[984]: rm: cannot remove '/opt/cni/bin/*': No such file or directory
machine1# [   28.328598] kubelet-bootstrap-start[984]: Linking cni package: /nix/store/y9vzvrnkbl5cg1j4x0vpkryw1p6l2ihd-cni-0.6.0
```
Here's the Nix responsible for that service:
```nix
      systemd.services.kubelet-bootstrap = {
        description = "Boostrap Kubelet";
        wantedBy = ["kubernetes.target"];
        after = ["docker.service" "network.target"];
        path = with pkgs; [ docker ];
        script = ''
          ${concatMapStrings (img: ''
            echo "Seeding docker image: ${img}"
            docker load <${img}
          '') cfg.kubelet.seedDockerImages}

          rm /opt/cni/bin/* || true
          ${concatMapStrings (package: ''
            echo "Linking cni package: ${package}"
            ln -fs ${package.plugins}/* /opt/cni/bin
          '') cfg.kubelet.cni.packages}
        '';
        serviceConfig = {
          Slice = "kubernetes.slice";
          Type = "oneshot";
        };
      };
```
So that first log line was benign. Let's now look at that directory that was linked:
```
$ tree /nix/store/y9vzvrnkbl5cg1j4x0vpkryw1p6l2ihd-cni-0.6.0/bin
/nix/store/y9vzvrnkbl5cg1j4x0vpkryw1p6l2ihd-cni-0.6.0/bin
└── cnitool
```
That's no good -- that's supposed to contain all of the [reference plugins](https://github.com/containernetworking/plugins), *not* the [`cnitool`](https://github.com/containernetworking/cni) binary. I'm not sure how we got here, but I could picture something like upstream splitting what was one repo into two separate repos; we update our `cni` package and unintentionally break Kubernetes along the way. Oops.
