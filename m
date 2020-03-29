From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: init at unstable-2020-10-02
Date: Sun, 29 Mar 2020 11:31:50 +0000
Message-ID: <82860.rc399784264@nixpkgs.nixlore.dev>
In-Reply-To: <82860.rc399722260@nixpkgs.nixlore.dev>
References: <82860@nixpkgs.nixlore.dev> <82860.rc399722260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82860#discussion_r399784264
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/flips/default.nix b/pkgs/tools/compression/flips/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ gtk3 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp flips $out/bin/flips
> +  '';
> +
> +  meta = with stdenv.lib; {

If you're able to fix the `Makefile` and submit patch upstream that is one option, or you can simply adjust `platforms`. I'm good either way.
