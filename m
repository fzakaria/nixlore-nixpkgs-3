From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rubyMinimal
Date: Mon, 16 Dec 2019 12:15:56 +0000
Message-ID: <75566.rc358201448@nixpkgs.nixlore.dev>
In-Reply-To: <75566.rc357750026@nixpkgs.nixlore.dev>
References: <75566@nixpkgs.nixlore.dev> <75566.rc357750026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75566#discussion_r358201448
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -145,6 +150,13 @@ let
> [...]
>            sed -i '/NROFF/d' $out/lib/ruby/*/*/rbconfig.rb
>  
> +          ${lib.optionalString removeReferenceToCC ''
> +              # Get rid of the CC runtime dependency
> +              ${removeReferencesTo}/bin/remove-references-to \
> +                -t ${stdenv.cc} \
> +                $out/lib/libruby.so.*
> +          ''}

> $ nix-shell -p ruby --run 'ruby -e "puts RbConfig::CONFIG[\'configure_args\']"'
> '--prefix=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5' '--bindir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/bin' '--sbindir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/sbin' '--includedir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/include' '--oldincludedir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/include' '--mandir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/share/man' '--infodir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/share/info' '--docdir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/share/doc/' '--libdir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/lib' '--libexecdir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/libexec' '--localedir=/nix/store/b3lhi1wlia02vyd94jk56bm3kvgf1yc0-ruby-2.6.5/share/locale' '--enable-shared' '--enable-pthread'   'CC=gcc' 'CXX=g++'

Dunno which gems need it at runtime, I wouldn’t risk it by default.
