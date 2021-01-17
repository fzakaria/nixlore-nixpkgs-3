From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Sun, 17 Jan 2021 16:57:35 +0000
Message-ID: <83434.rc559208278@nixpkgs.nixlore.dev>
In-Reply-To: <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r559208278
X-GitHub-Login: ivankovnatsky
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

according to these kind of changes: https://github.com/NixOS/nixpkgs/pull/109638

we need to accommodate `stdenv.lib -> lib`.
