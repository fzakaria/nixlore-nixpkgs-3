From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Tue, 26 May 2020 09:03:19 +0000
Message-ID: <88434.rc430263378@nixpkgs.nixlore.dev>
In-Reply-To: <88434.patch.c784d3ab76e8@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.patch.c784d3ab76e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r430263378
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
> @@ -64,11 +67,31 @@ with lib;
> [...]
>          Type = "notify";
> -        # when running the config test, don't be quiet so we can see what goes wrong
> -        ExecStartPre = "${pkgs.haproxy}/sbin/haproxy -c -f ${haproxyCfg}";
> -        ExecStart = "${pkgs.haproxy}/sbin/haproxy -Ws -f ${haproxyCfg}";
> -        Restart = "on-failure";
> +        ExecStartPre = [
> +          # when the master process receives USR2, it reloads itself using exec(argv[0]),
> +          # so we create a symlink in and update it before reloading

```suggestion
          # so we create a symlink there and update it before reloading
```
or `s/there/at this location/`
