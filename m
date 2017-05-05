From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mb2md: init at 3.20
Date: Fri, 05 May 2017 15:12:04 +0000
Message-ID: <25457.rc115020193@nixpkgs.nixlore.dev>
In-Reply-To: <25457.patch.8d03054f77a3@nixpkgs.nixlore.dev>
References: <25457@nixpkgs.nixlore.dev> <25457.patch.8d03054f77a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25457#discussion_r115020193
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mb2md/default.nix b/pkgs/tools/text/mb2md/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/mb2md \
> +      --set PERL5LIB "${lib.makePerlPath perlDeps}"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "mbox to maildir tool";
> +    license = [ licenses.publicDomain ];

meta.license is not a list.
