From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Mon, 17 Jul 2017 18:07:25 +0000
Message-ID: <27426.c315834610@nixpkgs.nixlore.dev>
In-Reply-To: <27426@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#issuecomment-315834610
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
(mkRenamedOptionModule [ "services" "nginx" "virtualHosts" "<name>" "enableSSL" ] [ "services" "nginx" "virtualHosts" "<name>" "onySSL" ])
```
gives this error:
```
error: The option `services.nginx.virtualHosts' in `src/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix' is a prefix of options in `src/nixpkgs/nixos/modules/rename.nix'.
```
