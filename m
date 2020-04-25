From: "dreamer" <dreamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Sat, 25 Apr 2020 19:51:33 +0000
Message-ID: <85744.rc415131629@nixpkgs.nixlore.dev>
In-Reply-To: <85744.patch.b7e45f7bf1af@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.patch.b7e45f7bf1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r415131629
X-GitHub-Login: dreamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cp $src/contrib/linux/dosbox-staging.desktop $out/share/applications/dosbox-staging.desktop
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp $src/contrib/icons/dosbox-staging.svg $out/share/icons/hicolor/scalable/apps/dosbox-staging.svg
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A modernized DOS emulator";
> +    homepage = "https://github.com/dreamer/dosbox-staging";

I don't know what are NixOS recommendations for this field - this address was the best one when the package was initially created, but I suggest replacing with https://dosbox-staging.github.io/
