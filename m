From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeweb: init at 1.15.7
Date: Tue, 13 Oct 2020 06:23:01 +0000
Message-ID: <88921.rc503693527@nixpkgs.nixlore.dev>
In-Reply-To: <88921.rc503655696@nixpkgs.nixlore.dev>
References: <88921@nixpkgs.nixlore.dev> <88921.rc503655696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88921#discussion_r503693527
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keeweb/default.nix b/pkgs/applications/misc/keeweb/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    homepage = "https://keeweb.info/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ sikmir ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +  };
> +
> +  linux = appimageTools.wrapType2 rec {
> +    inherit name src meta;

`appimageTools.wrapType2` and `appimageTools.extractType2` require `name` argument. See https://github.com/NixOS/nixpkgs/blob/be2c00811b3fbb42b321ae497b9870b068fd4a79/pkgs/build-support/appimage/default.nix#L50 and https://github.com/NixOS/nixpkgs/blob/be2c00811b3fbb42b321ae497b9870b068fd4a79/pkgs/build-support/appimage/default.nix#L29
