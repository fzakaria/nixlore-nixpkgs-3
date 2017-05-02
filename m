From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Tue, 02 May 2017 05:19:26 +0000
Message-ID: <25426.c298499676@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-298499676
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also..
I have 1.6.2 already deployed on my cluster of 3 servers with nixops, but without many features that I listed above

and single node configuration:
```
    services.kubernetes.roles = ["master" "node"];
    services.kubernetes.apiserver.storageBackend = "etcd3";
    services.kubernetes.apiserver.securePort = 4443;
    services.kubernetes.apiserver.port = 4480;
    services.kubernetes.apiserver.extraOpts = "--v=2";
    services.kubernetes.kubelet.hostname = "192.168.88.79";
    services.kubernetes.dns.serverIp = "10.10.10.11";
    services.kubernetes.dashboard.enable = true;
    services.dnsmasq.enable = true;
    services.dnsmasq.servers = ["/${config.services.kubernetes.dns.domain}/${config.services.kubernetes.dns.serverIp}#53"];
    virtualisation.docker.extraOptions = "--iptables=false --ip-masq=false -b cbr0";
    networking.bridges.cbr0.interfaces = [];
    networking.interfaces.cbr0 = {};
    networking.firewall.trustedInterfaces = ["cbr0"];
    networking.nat.internalInterfaces = ["cbr0"];
    networking.nat.externalInterface = "wlp3s0";
```

oh, and I almost forgot, any help is appreciated, specially for testing
