From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apfs-fuse: init at 20190723
Date: Thu, 15 Aug 2019 20:18:10 +0000
Message-ID: <66661.rc314480383@nixpkgs.nixlore.dev>
In-Reply-To: <66661.patch.3b23c5fdf10f@nixpkgs.nixlore.dev>
References: <66661@nixpkgs.nixlore.dev> <66661.patch.3b23c5fdf10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66661#discussion_r314480383
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/apfs-fuse/default.nix b/pkgs/tools/filesystems/apfs-fuse/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "apfs-fuse-${version}";
> +  version = "20190723"; # No release tags yet, so just using date of last commit
> +
> +  src = fetchFromGitHub {
> +    owner = "sgan81";
> +    repo = "apfs-fuse";

A common pattern here is to use `repo = pname;`.
