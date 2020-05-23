From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Sat, 23 May 2020 21:46:49 +0000
Message-ID: <88434.rc429580718@nixpkgs.nixlore.dev>
In-Reply-To: <88434.rc429530902@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.rc429530902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r429580718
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

`haproxy` goes further than what the linked comment proposes - it doesn't yet talk about applications that support re-executing themselves with a new binary.

If we add support for something like this, generating the `/run/haproxy/haproxy` symlink in `ExecStartPre` easily won't work.
The line in `ExecStartPre` will change on a new haproxy binary (so the logic would normally decide to restart), and even if we'd add a special case for that, the symlink won't be updated if you `systemctl reload` after a new binary has been deployed.

If we do necessary changes in the module, can we make use of systemd sockets for seamless restarts, of `haproxy.service`, by making use of its `expose-fds` haproxy functionality?
