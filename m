From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Sun, 26 May 2019 02:50:11 +0000
Message-ID: <61979.rc287580038@nixpkgs.nixlore.dev>
In-Reply-To: <61979.patch.07cac4f9bec7@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev> <61979.patch.07cac4f9bec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#discussion_r287580038
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    for x in 16x16 32x32 48x48 64x64 128x128 256x256; do
> +      cp src/resources/icons/$x/vnote.png $out/share/icons/hicolor/$x/apps/vnote.png
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  nativeBuildInputs = [ qt5.qmake ];

I notice that `vnote` includes a `CMakeLists.txt` in their repo. Is there a particular reason you used `qmake` file instead? Just curious.
