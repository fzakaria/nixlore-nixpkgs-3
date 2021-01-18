From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Mon, 18 Jan 2021 21:51:03 +0000
Message-ID: <83434.rc559808660@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc559208278@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc559208278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r559808660
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +        org.cryptomator.launcher.Cryptomator
> +EOF
> +
> +    chmod +x $out/usr/share/cryptomator/cryptomator
> +    ln -s $out/usr/share/cryptomator/cryptomator $out/bin/cryptomator
> +
> +    wrapProgram "$out/usr/share/cryptomator/cryptomator" \
> +     --prefix PATH : "$out/usr/share/cryptomator/libs/:${stdenv.lib.makeBinPath [ openjdk glib ]}" \

Done
