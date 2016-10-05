From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: fix missing X server logs
Date: Wed, 05 Oct 2016 16:48:49 +0000
Message-ID: <19235.rc82018051@nixpkgs.nixlore.dev>
In-Reply-To: <19235.rc81910973@nixpkgs.nixlore.dev>
References: <19235@nixpkgs.nixlore.dev> <19235.rc81910973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19235#discussion_r82018051
X-GitHub-Login: aske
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

@groxxda I believe it was fixed in #19108, systemd-journald should just restart now on rebuild  (and restarts don't break the pipe, as was concluded in #16096).
