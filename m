From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt 5.7 / qt-installer-framework: Init at 2.0.3
Date: Wed, 03 May 2017 02:10:30 +0000
Message-ID: <23620.rc114463266@nixpkgs.nixlore.dev>
In-Reply-To: <23620.patch.7cba82003bff@nixpkgs.nixlore.dev>
References: <23620@nixpkgs.nixlore.dev> <23620.patch.7cba82003bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23620#discussion_r114463266
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.7/qtinstaller.nix b/pkgs/development/libraries/qt-5/5.7/qtinstaller.nix
> @@ -0,0 +1,34 @@
> [...]
> +      url = "${mirror}/official_releases/qt-installer-framework/2.0.3/qt-installer-framework-opensource-2.0.3-src.tar.gz";
> +      sha256 = "003gwjg02isw8qjyka377g1ahlisfyi44l6xfa4hvvdgqqq0hy2f";
> +      name = "qt-installer-framework-opensource-src-2.0.3.tar.gz";
> +  };
> +
> +  outputs = [ "out" "dev" "doc" ];
> +
> +  installPhase = ''

When you override a phase like this, the first line must be `runHook preInstall` and the last line must be `runHook postInstall`.
