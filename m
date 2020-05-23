From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Sat, 23 May 2020 18:10:20 +0000
Message-ID: <88434.rc429566523@nixpkgs.nixlore.dev>
In-Reply-To: <88434.rc429530902@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.rc429530902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r429566523
X-GitHub-Login: pstch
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

> Changes of the underlying binary, change of sandboxing or other systemd options should basically always restart the service, as there's no way to apply these to an already running process.

In haproxy's case, changing the underlying binary should not restart the service, since haproxy can change it itself while preserving the connections using `expose-fd` which is already in use in this NixOS module. The last change I made (using a symlink in `/run/haproxy/haproxy` to start haproxy) allows this to work properly.

It's important to avoid haproxy restarts as much as we can, because in production this can cause significant disruption (losing all established connections), so if the changes you are proposing in #49528 are implemented, we need to expose a setting allowing `haproxy` to be reloaded even if the binary is updated.

> After something like this has landed, we could probably just make use of haproxy's "bind to a specific fd" functionality to provide seamless reloads: https://news.ycombinator.com/item?id=8004153

This is already enabled in this NixOS module (`expose-fds` is set globally), but it wasn't used before this PR since it only works with `Reload` : if the old process is killed before the new one is started, the FDs cannot be forwarded.

Indeed, `reloadIfChanged` comes with the problem that sandboxing options are never updated, and that's a problem that should be fixed.
