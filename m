From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sun, 04 Aug 2019 16:38:22 +0000
Message-ID: <65283.rc310394613@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.1eb8f58130ff@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.1eb8f58130ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310394613
X-GitHub-Login: aanderse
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

Might be worth using `perl.withPackages` here like so:
```
perlEnv = perl.withPackages (p: with p; [ DBI DBDSQLite FileBaseDir TryTiny CaptureTiny ConfigSimple Switch ]);
```
Then you will have a `perl` binary (`perlEnv.interpreter`) which has everything you need, without the need to mess with `-I` and `PERL5LIB`.
