From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 11:47:39 +0000
Message-ID: <65283.rc307962951@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307962951
X-GitHub-Login: aanderse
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

On the [ArchWiki](https://wiki.archlinux.org/index.php/X2Go) I saw reference to a `systemd` service. Don't we need this service as well? If so, this step could be added to `ExecStartPre`.
