From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 23:41:43 +0000
Message-ID: <65283.rc307980671@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307962951@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307962951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307980671
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,54 @@
> [...]
> +        ${utillinux}/bin/setsid ${gawk}/bin/awk ${gnused}/bin/sed \
> +        ${coreutils}/bin/cp ${coreutils}/bin/chmod
> +      do
> +        ln -sf $util /usr/local/bin/
> +      done
> +      if [ ! -f /var/lib/x2go/x2go_sessions ]
> +      then
> +        ${x2goserver}/bin/x2godbadmin --createdb

No, actually the systemd service there (and here now, I have added it) just cleans up stale session entries.
The actual server-startup is handled via shell-commands through SSH, there is no "server" component as such.
