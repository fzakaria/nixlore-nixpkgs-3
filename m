From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Fri, 30 Aug 2019 17:27:05 +0000
Message-ID: <65283.rc319607736@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc319564418@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc319564418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r319607736
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,134 @@
> [...]
> +      done
> +      mkdir -p /var/lib/x2go/conf
> +      cp -r ${x2goserver}/etc/x2go/* /var/lib/x2go/conf/
> +      ln -sf ${x2goServerConf} /var/lib/x2go/conf/x2goserver.conf
> +      ln -sf ${x2goAgentOptions} /var/lib/x2go/conf/x2goagent.options
> +      if [ ! -f /var/lib/x2go/db/x2go_sessions ]
> +      then
> +        ${x2goserver}/bin/x2godbadmin --createdb

That worked. It is nicer, although the list of binaries is a bit annoying, because I didn't find a way to iterate on `${x2goserver}/bin/*`.
