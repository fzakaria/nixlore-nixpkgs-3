From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make daemons run as non-root
Date: Tue, 15 Jun 2021 02:15:31 +0000
Message-ID: <41092.c861117955@nixpkgs.nixlore.dev>
In-Reply-To: <41092@nixpkgs.nixlore.dev>
References: <41092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41092#issuecomment-861117955
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gstrauss a fairly common pattern is to use capabilities in this case:
```
services.lighttpd.serviceConfig.AmbientCapabilities = mkIf (cfg.port < 1024) "cap_net_bind_service";
```
