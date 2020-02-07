From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofimoji: init
Date: Fri, 07 Feb 2020 12:17:18 +0000
Message-ID: <78110.rc376361785@nixpkgs.nixlore.dev>
In-Reply-To: <78110.patch.6c949fd4d456@nixpkgs.nixlore.dev>
References: <78110@nixpkgs.nixlore.dev> <78110.patch.6c949fd4d456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78110#discussion_r376361785
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  installPhase = ''
> +    cp . -R $out
> +    makeWrapper $out/src/picker/rofimoji.py $out/bin/rofimoji \
> +      --prefix PATH : ${lib.makeBinPath [ xdotool xsel rofi ]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/fdw/rofimoji;

The URL syntax is on it's way out since this RFC is approved: https://github.com/NixOS/rfcs/pull/45

So it should be a quoted string.
