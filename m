From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Tue, 28 May 2019 17:31:09 +0000
Message-ID: <61979.rc288219082@nixpkgs.nixlore.dev>
In-Reply-To: <61979.rc287580038@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev> <61979.rc287580038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#discussion_r288219082
X-GitHub-Login: kuznero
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

Tried without `qmake` and it does not seems to be able to figure out how to build it without it. So, will keep it as native build dependency for now.
