From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Sat, 23 May 2020 22:16:58 +0000
Message-ID: <88434.rc429582411@nixpkgs.nixlore.dev>
In-Reply-To: <88434.rc429530902@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.rc429530902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r429582411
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

> [...] won't be updated if you systemctl reload after a new binary has been deployed.

Ah yes, but that's just because I forgot to recreate the symlink in `Reload`. I corrected this in the last push.

> If we do necessary changes in the module, can we make use of systemd sockets for seamless restarts, of haproxy.service, by making use of its expose-fds haproxy functionality?

We are already using `expose-fds` in this PR, it's used to transfer the socket between the old and new binary. Using systemd sockets should be possible, but I don't think that it is a good solution, as it would force the user to configure the bound addresses outside of haproxy's configuration. It also breaks the possibility for the user to bind to additional addresses using haproxy's CLI, something that is very important in HA scenarios.

In my opinion, the current form of this PR is the best way to allow seamless reloads. Of course, if the changes you propose in #49258 are implemented, we would need some way to indicate that the service should not be restarted even if the package is updated.

**EDIT:** If you like it better, I can drop the `reloadIfChanged` option from this PR. I think the rest of the work done to allow seamless reloads should still be included so that users can enable it themselves, although I also think that this should be the default behaviour : not being able to apply new systemd sandboxing options is much less of a problem than losing connections when restarting.
