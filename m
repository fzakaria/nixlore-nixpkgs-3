From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: init at 0.4.2
Date: Wed, 25 Oct 2017 08:35:15 +0000
Message-ID: <30687.rc146787372@nixpkgs.nixlore.dev>
In-Reply-To: <30687.patch.567af369481f@nixpkgs.nixlore.dev>
References: <30687@nixpkgs.nixlore.dev> <30687.patch.567af369481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30687#discussion_r146787372
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    wrapProgram "$out/bin/kitty" --prefix PATH : "$out/bin:${stdenv.lib.makeBinPath [ imagemagick ]}"
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/kovidgoyal/kitty;
> +    description = "A modern, hackable, featureful, OpenGL based terminal emulator";
> +    license = licenses.gpl3;

Do you want to maintain this package?
