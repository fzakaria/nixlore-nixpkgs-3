From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clerk: init at 875963b
Date: Thu, 13 Oct 2016 19:15:16 +0000
Message-ID: <19505.rc83290761@nixpkgs.nixlore.dev>
In-Reply-To: <19505.patch.d6d6456b8692@nixpkgs.nixlore.dev>
References: <19505@nixpkgs.nixlore.dev> <19505.patch.d6d6456b8692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19505#discussion_r83290761
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clerk/default.nix b/pkgs/applications/audio/clerk/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildPhase = ''
> +    echo skipping build phase...
> +  '';
> +
> +  installPhase = ''
> +    DESTDIR=$out PREFIX=/ make install
> +    wrapProgram $out/bin/clerk $out/bin/clerk \
> +      --prefix PATH : "${stdenv.lib.makeBinPath [ rofi mpc_cli perl utillinux ]}"

it tried to start `notify-send`, when I tested it.
