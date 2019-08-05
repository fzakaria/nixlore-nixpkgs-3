From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 10:49:00 +0000
Message-ID: <65283.rc310545224@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc310411719@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc310411719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310545224
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,121 @@
> [...]
> +      if [ ! -f /var/lib/x2go/x2go_sessions ]
> +      then
> +        ${x2goserver}/bin/x2godbadmin --createdb
> +      fi
> +      cp -r ${x2goserver}/etc/x2go/* /var/lib/x2go/conf/
> +      ln -sf ${x2goServerConf} /var/lib/x2go/conf/x2goserver.conf
> +      ln -sf ${x2goAgentOptions} /var/lib/x2go/conf/x2goagent.options
> +      chmod o+rx /var/lib/x2go

This is actually a fix for a chmod in `--createdb` earlier. I'll change the home directory (which is where the sqlite db is put) to `/var/lib/x2go/db` and put `/var/lib/x2go` in tmpfiles.
