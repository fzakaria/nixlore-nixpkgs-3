From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Thu, 21 Feb 2019 22:10:24 +0000
Message-ID: <55998.rc259137881@nixpkgs.nixlore.dev>
In-Reply-To: <55998.patch.64c958e9a4ca@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev> <55998.patch.64c958e9a4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#discussion_r259137881
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -1,199 +1,165 @@
> [...]
> +      cp -r std $out/include/d2
> +      cp -r etc $out/include/d2
> +
> +      wrapProgram $out/bin/dmd \
> +          --prefix PATH ":" "${targetPackages.stdenv.cc}/bin" \
> +          --set-default CC "${targetPackages.stdenv.cc}/bin/cc"
> +
> +      sed -e "s|outputDirectory|$out|g" ${dmdConfFile} > $out/bin/dmd.conf

We usually use `@out@`. That can be substituted using `substituteInPlace "$out/bin/dmd.conf" --subst-var out`. Not a blocker for this PR, especially given that you were pushed into this when asked to use `toINI`.
