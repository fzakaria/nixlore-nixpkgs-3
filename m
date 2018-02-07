From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Wed, 07 Feb 2018 12:27:36 +0000
Message-ID: <34687.rc166602340@nixpkgs.nixlore.dev>
In-Reply-To: <34687.rc166568048@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev> <34687.rc166568048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#discussion_r166602340
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [ bash fakeroot makeWrapper ];
> +
> +  installPhase =
> +    ''
> +      mkdir -p $out
> +      fakeroot -- bash libinput-gestures-setup -d "$out" install
> +      mv $out/usr/bin $out/bin-unwrapped

Looks like `wrapProgram` already sets `--argv0`. I tried setting it manually, but that still didn't work.
