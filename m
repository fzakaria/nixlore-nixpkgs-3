From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: init at 0.29
Date: Sun, 14 Jan 2018 15:00:30 +0000
Message-ID: <33858.rc161400395@nixpkgs.nixlore.dev>
In-Reply-To: <33858.patch.cb6a25db0aff@nixpkgs.nixlore.dev>
References: <33858@nixpkgs.nixlore.dev> <33858.patch.cb6a25db0aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33858#discussion_r161400395
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/spectre-meltdown-checker/default.nix b/pkgs/tools/security/spectre-meltdown-checker/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ binutils ];
> +
> +  installPhase = with stdenv.lib; ''
> +    install -Dt $out/lib spectre-meltdown-checker.sh
> +    makeWrapper $out/lib/spectre-meltdown-checker.sh $out/bin/spectre-meltdown-checker \
> +      --prefix PATH : ${makeBinPath [ binutils ]}

`readelf` is in `binutils-uwrapped`
