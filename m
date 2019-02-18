From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Mon, 18 Feb 2019 23:21:17 +0000
Message-ID: <55998.rc257849623@nixpkgs.nixlore.dev>
In-Reply-To: <55998.rc257802928@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev> <55998.rc257802928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#discussion_r257849623
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -1,199 +1,163 @@
> [...]
> +      cp -r etc $out/include/d2
> +
> +      wrapProgram $out/bin/dmd \
> +          --prefix PATH ":" "${targetPackages.stdenv.cc}/bin" \
> +          --set-default CC "${targetPackages.stdenv.cc}/bin/cc"
> +
> +      cd $out/bin
> +      tee dmd.conf << EOF

I'd say it's just a better practice, since it's in nix for this purpose.
