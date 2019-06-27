From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: support running the testsuite.
Date: Thu, 27 Jun 2019 11:16:25 +0000
Message-ID: <63808.rc298126120@nixpkgs.nixlore.dev>
In-Reply-To: <63808.rc297960147@nixpkgs.nixlore.dev>
References: <63808@nixpkgs.nixlore.dev> <63808.rc297960147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63808#discussion_r298126120
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
> @@ -192,7 +194,9 @@ stdenv.mkDerivation ({
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [ texinfo which gettext ]
> -    ++ (optional (perl != null) perl);
> +    ++ (optional (perl != null) perl)
> +    ++ (optional (expect != null) expect)
> +    ++ (optional (expect != null) dejagnu);

Heh, copy & paste fail. I would prefer if it was gated on `doCheck`, although I'm worried that if I just do that then afterwards use `.override({...}: { doCheck = true; })` it won't add those dependencies after the fact (I'm not sure how lazy these fields are tbh).
