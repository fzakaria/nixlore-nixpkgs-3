From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmst: 2017.03.18 -> 2017.09.19
Date: Mon, 18 Dec 2017 09:48:30 +0000
Message-ID: <32789.rc157438180@nixpkgs.nixlore.dev>
In-Reply-To: <32789.rc157393540@nixpkgs.nixlore.dev>
References: <32789@nixpkgs.nixlore.dev> <32789.rc157393540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32789#discussion_r157438180
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cmst/default.nix b/pkgs/tools/networking/cmst/default.nix
> @@ -1,41 +1,33 @@
> [...]
> -      --replace "/usr/share" "$out/share"
> -  '';
> -
> -  postInstall = ''
> -    wrapProgram $out/bin/cmst \
> -      --prefix "QTCOMPOSE" ":" "${libX11}/share/X11/locale"
> +  postPatch = ''
> +    for f in cmst.pri \

Done.
