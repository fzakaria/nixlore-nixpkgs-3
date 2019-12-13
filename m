From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rubyMinimal
Date: Fri, 13 Dec 2019 18:52:18 +0000
Message-ID: <75566.rc357783636@nixpkgs.nixlore.dev>
In-Reply-To: <75566.rc357750026@nixpkgs.nixlore.dev>
References: <75566@nixpkgs.nixlore.dev> <75566.rc357750026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75566#discussion_r357783636
X-GitHub-Login: Mic92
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

Does this break jit compiling?
