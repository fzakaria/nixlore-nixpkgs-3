From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sun, 09 Sep 2018 12:33:19 +0000
Message-ID: <46365.rc216156199@nixpkgs.nixlore.dev>
In-Reply-To: <46365.patch.0f760506be44@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.patch.0f760506be44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216156199
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quilter/default.nix b/pkgs/applications/editors/quilter/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    gnome3.libgee
> +  ];
> +
> +  LIBRARY_PATH = stdenv.lib.makeLibraryPath [ discount ];
> +
> +  patches = [
> +    # Fixes build with vala 0.42
> +    (fetchpatch {

While at it, could you upstream this as well?
