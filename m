From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sun, 04 Aug 2019 20:08:55 +0000
Message-ID: <65283.rc310401761@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc310394613@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc310394613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310401761
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goserver/default.nix b/pkgs/applications/networking/remote/x2goserver/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    do
> +      wrapProgram $i \
> +        --prefix PATH : ${lib.makeBinPath binaryDeps} \
> +        --set PERL5LIB "${perlPackages.makeFullPerlPath perlDeps}:$out"
> +    done
> +    # We're patching @INC of the setgid wrapper, because we can't mix
> +    # wrapProgram (for PERL5LIB) with security.wrappers (for setgid)
> +    sed -i "s,bin/perl -XU,bin/perl $perlInc -I $out -XU," \

I did, unfortunately the perl-wrapper also works via an extra PERL5LIB shell wrapper, and because of that indirection the setguid x2go is lost again. But at least I can now patch in the environment site_perl, which is a lot shorter.
