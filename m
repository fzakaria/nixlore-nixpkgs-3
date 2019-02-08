From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lguf-brightness: Init at 2018-02-07
Date: Fri, 08 Feb 2019 14:47:20 +0000
Message-ID: <55406.rc255100631@nixpkgs.nixlore.dev>
In-Reply-To: <55406.patch.e7388fedc46c@nixpkgs.nixlore.dev>
References: <55406@nixpkgs.nixlore.dev> <55406.patch.e7388fedc46c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55406#discussion_r255100631
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lguf-brightness/default.nix b/pkgs/misc/lguf-brightness/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    install -D lguf_brightness $out/bin/lguf_brightness
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Adjust brightness for LG UltraFine 4K display (cross platform)";
> +    homepage = https://github.com/periklis/lguf-brightness;
> +    licence = licences.lgp2_1;

This should be:
```
license = licenses.lgpl21Plus;
```

Both spelling of license, licenses and the name of the actual license :-)

That's why the eval breaks.
