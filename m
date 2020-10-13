From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: init at 2020.09
Date: Tue, 13 Oct 2020 15:57:45 +0000
Message-ID: <86894.rc504070192@nixpkgs.nixlore.dev>
In-Reply-To: <86894.patch.d4b420a9dfc2@nixpkgs.nixlore.dev>
References: <86894@nixpkgs.nixlore.dev> <86894.patch.d4b420a9dfc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86894#discussion_r504070192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/koreader/koreader";
> +    description =
> +      "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
> +    platforms = intersectLists platforms.x86_64 platforms.linux;
> +    license = licenses.agpl3;

`agpl3` is unclear, use `agpl3Plus` or `agpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
