From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lguf-brightness: Init at 2018-02-07
Date: Fri, 08 Feb 2019 14:55:38 +0000
Message-ID: <55406.rc255103756@nixpkgs.nixlore.dev>
In-Reply-To: <55406.rc255100631@nixpkgs.nixlore.dev>
References: <55406@nixpkgs.nixlore.dev> <55406.rc255100631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55406#discussion_r255103756
X-GitHub-Login: periklis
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

Good catch! Sorry i was blind by nix-build working due to a previous successful build. In addition i didn't notice this mistake cause of i didn't get any notification from the checks below.
