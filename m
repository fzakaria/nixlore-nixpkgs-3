From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Wed, 22 Apr 2020 20:06:39 +0000
Message-ID: <85043.rc413291358@nixpkgs.nixlore.dev>
In-Reply-To: <85043.patch.d0de9702795d@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev> <85043.patch.d0de9702795d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#discussion_r413291358
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -724,14 +728,15 @@ in
> [...]
>            Group = cfg.group;
>            Type = "forking";
>            PIDFile = "${runtimeDir}/httpd.pid";
>            Restart = "always";
>            RestartSec = "5s";
>            RuntimeDirectory = "httpd httpd/runtime";
>            RuntimeDirectoryMode = "0750";
> +          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];

With only 
```
AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
```
capabilities:
```
CapInh: 0000000000000400
CapPrm: 0000000000000400
CapEff: 0000000000000400
CapBnd: 0000003fffffffff
CapAmb: 0000000000000400
```
With
```
AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
```
```
CapInh: 0000000000000400
CapPrm: 0000000000000400
CapEff: 0000000000000400
CapBnd: 0000000000000400
CapAmb: 0000000000000400
```
May add `CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];` ?
