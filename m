From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Sat, 23 May 2020 17:22:11 +0000
Message-ID: <88434.rc429563319@nixpkgs.nixlore.dev>
In-Reply-To: <88434.rc429530902@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.rc429530902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r429563319
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
> @@ -60,15 +60,31 @@ with lib;
> [...]
>          ExecStartPre = "${pkgs.haproxy}/sbin/haproxy -c -f ${haproxyCfg}";
> -        ExecStart = "${pkgs.haproxy}/sbin/haproxy -Ws -f ${haproxyCfg}";
> -        Restart = "on-failure";
> +        ExecStart = "${pkgs.haproxy}/sbin/haproxy -Ws -f ${haproxyCfg} -p /run/haproxy/haproxy.pid";
> +        # support seamless reload
> +        ExecReload = [
> +          "${pkgs.haproxy}/sbin/haproxy -c -f ${haproxyCfg}"
> +          "${pkgs.coreutils}/bin/kill -USR2 $MAINPID"

Hrm, I'm not sure if this brings us any further to the goal of only restarting where necessary.

I spend quite some thoughts earlier on how to handle reloads and restarts, and `reloadIfChanged` currently doesn't really work the way it should. I just wrote down in more detail an idea on how to fix this properly in https://github.com/NixOS/nixpkgs/issues/49528#issuecomment-622196884.

After something like this has landed, we could probably just make use of haproxy's "bind to a specific fd" functionality to provide seamless reloads: https://news.ycombinator.com/item?id=8004153
