From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosdepth: init 0.2.3
Date: Sat, 07 Jul 2018 21:19:32 +0000
Message-ID: <43096.rc200822374@nixpkgs.nixlore.dev>
In-Reply-To: <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
References: <43096@nixpkgs.nixlore.dev> <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43096#discussion_r200822374
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mosdepth/default.nix b/pkgs/applications/science/biology/mosdepth/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fixupPhase = "patchelf --set-rpath ${stdenv.cc.cc.lib}/lib:${makeLibraryPath [ stdenv.cc.cc htslib pcre ]} $out/bin/mosdepth";
> +
> +  meta = with stdenv.lib; {
> +    description = "fast BAM/CRAM depth calculation for WGS, exome, or targeted sequencing.";
> +    license = licenses.mit;
> +    homepage = https://github.com/brentp/mosdepth;
> +    maintainers = with maintainers; [ jbedo ];
> +    platforms = stdenv.lib.platforms.linux;

You can use `platforms = platforms.linux;` here as you have a `with stdenv.lib;` above.
