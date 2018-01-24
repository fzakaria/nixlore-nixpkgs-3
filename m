From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poor quality of aria2 package
Date: Wed, 24 Jan 2018 19:50:42 +0000
Message-ID: <34241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34241
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

if you activate the service with
`  services.aria2.enable = true;`

1. there is no webui 
which is fair its not in the main package

2. the service only listens locally 
it makes no sense to me because:
```
    networking.firewall = mkIf cfg.openPorts {
      allowedUDPPortRanges = config.services.aria2.listenPortRange;
      allowedTCPPorts = [ config.services.aria2.rpcListenPort ];
    };
```

it opens by itself the firewall ports which could be a security whole, except the service don't listen to other interfaces

so you have to add 
` services.aria2.extraArguments = "--rpc-listen-all";`

to be able to connect to that service.

I think it should NOT open the port by default in the firewall but add the --rpc-listen-all paramenter as default?

Then the client situation, I already told there is no webui, so you need a non-web client, the cli client which many ui clients also depends on is aria2rpc which is actually in the package under /share/doc... 

- but its not in some environment path
- its not executable, and
- its based on ruby so the dependencies for that get not installed.

The only way to use this as a service with nixos is with the uGet package I guess, if it not also depends on aria2rpc.

Not to mention the problem that its currently not in the plugins.nix file imported so you can't install it easily.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34241
