From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: init at 2020.09
Date: Tue, 13 Oct 2020 04:01:50 +0000
Message-ID: <86894.rc503653843@nixpkgs.nixlore.dev>
In-Reply-To: <86894.patch.d4b420a9dfc2@nixpkgs.nixlore.dev>
References: <86894@nixpkgs.nixlore.dev> <86894.patch.d4b420a9dfc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86894#discussion_r503653843
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      $out/lib/koreader/fonts/droid/DroidSansMono.ttf
> +    wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
> +      stdenv.lib.makeLibraryPath [ gtk3-x11 SDL2 glib ]
> +    }
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/koreader/koreader";

Please add a license.
