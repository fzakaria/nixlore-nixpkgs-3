From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: fix missing X server logs
Date: Wed, 05 Oct 2016 17:00:02 +0000
Message-ID: <19235.rc82020269@nixpkgs.nixlore.dev>
In-Reply-To: <19235.rc81910973@nixpkgs.nixlore.dev>
References: <19235@nixpkgs.nixlore.dev> <19235.rc81910973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19235#discussion_r82020269
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -14,7 +14,7 @@ let
>    xserverWrapper = pkgs.writeScript "xserver-wrapper" ''
>      #!/bin/sh
>      ${concatMapStrings (n: "export ${n}=\"${getAttr n xEnv}\"\n") (attrNames xEnv)}
> -    exec ${dmcfg.xserverBin} ${dmcfg.xserverArgs} "$@"
> +    exec systemd-cat ${dmcfg.xserverBin} ${dmcfg.xserverArgs} "$@"

@groxxda I may have misdescribed the situation at the end of #16096, sorry. Applications do indeed fail only on stop and start, not on restarts (as you've rightly mentioned above), but restarts perform okay. So the core problem was that `nixos-rebuild` (or, to be more specific, our activation script) did a bad job at restarting services with sockets, and also `systemd-journald` wasn't configured to restart instead of start and stop. This behaviour was fixed in #19108, as @aske points out.

The other question is if it's okay to break some applications when `systemd-journald` is stopped. I argue yes, because it's a critical service (something like `dbus`) and, want we or not, invasively persists everywhere nowadays. Either way, stopping it is _not_ recommended under any circumstances, just like `dbus`, so several application failures are to be expected.

Therefore I think that we can safely assume that `systemd-cat` performs well now and use it in various places -- if there are no leftover cases when `systemd-journald` is stopped in NixOS by some scripts.

BTW, @aske, you mentioned that `xserver` performs okay even if the pipe if broken. That's quite interesting! I think that may be because X server handles `SIGPIPE` correctly, which is good news.
