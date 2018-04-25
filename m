From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add new fonts
Date: Wed, 25 Apr 2018 12:07:39 +0000
Message-ID: <39477.rc184034263@nixpkgs.nixlore.dev>
In-Reply-To: <39477.patch.8440100b4f88@nixpkgs.nixlore.dev>
References: <39477@nixpkgs.nixlore.dev> <39477.patch.8440100b4f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39477#discussion_r184034263
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/inziu-iosevka/default.nix b/pkgs/data/fonts/inziu-iosevka/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    cp *.ttf $out/share/fonts/truetype
> +  '';
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  meta = {
> +    description = "Inziu Iosevka font";
> +    homepage = https://be5invis.github.io/Iosevka/inziu;

I'm not sure if it makes sense to package a deprecated font which has been superseded by the Sarasa Gothic one, other than for historical record. Is there any reason anybody would want to use this one instead of Sarasa Gothic?
