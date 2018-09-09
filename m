From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sun, 09 Sep 2018 20:11:56 +0000
Message-ID: <46365.rc216168827@nixpkgs.nixlore.dev>
In-Reply-To: <46365.rc216156199@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.rc216156199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216168827
X-GitHub-Login: worldofpeace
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

It has been https://github.com/lainsce/quilter/commit/a58838213cd7f2d33048c7b34b96dc887 and https://github.com/lainsce/quilter/commit/d1800ce830343a1715bc83da3339816554896be5.

(I'll switch to using these commits because at the time I thought it wasn't upstreamed)
