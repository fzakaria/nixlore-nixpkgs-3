From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Sun, 31 May 2020 20:29:03 +0000
Message-ID: <88434.rc432981283@nixpkgs.nixlore.dev>
In-Reply-To: <88434.patch.c784d3ab76e8@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.patch.c784d3ab76e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r432981283
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
> @@ -64,11 +67,32 @@ with lib;
> [...]
> +          # when running the config test, don't be quiet so we can see what goes wrong
> +          "/run/haproxy/haproxy -c -f ${haproxyCfg}"
> +        ];
> +        ExecStart = "/run/haproxy/haproxy -Ws -f /etc/haproxy.cfg -p /run/haproxy/haproxy.pid";
> +        # support reloading
> +        ExecReload = [
> +          "${pkgs.coreutils}/bin/ln -sf ${pkgs.haproxy}/sbin/haproxy /run/haproxy/haproxy"
> +          "/run/haproxy/haproxy -c -f ${haproxyCfg}"

```suggestion
          "${pkgs.haproxy}/sbin/haproxy -c -f ${haproxyCfg}"
          "${pkgs.coreutils}/bin/ln -sf ${pkgs.haproxy}/sbin/haproxy /run/haproxy/haproxy"
```
