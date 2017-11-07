From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unextracted all cabal hashes
Date: Tue, 07 Nov 2017 12:26:03 +0000
Message-ID: <31333.rc149351600@nixpkgs.nixlore.dev>
In-Reply-To: <31333.rc149350843@nixpkgs.nixlore.dev>
References: <31333@nixpkgs.nixlore.dev> <31333.rc149350843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31333#discussion_r149351600
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
> @@ -1,34 +1,6 @@
> [...]
> -            mkdir -p $out/bin
> -            install -m755 partition-all-cabal-hashes $out/bin
> -          '';
> -      };
> -in fetchFromGitHub (src-spec //
> -  { postFetch = "${partition-all-cabal-hashes}/bin/partition-all-cabal-hashes $downloadedFile $out";
> -  })
> +fetchurl {

`fetchFromGitHub` is the whole cause of the problem. It extracts the tarball in full to a directory, which breaks on macOS when that tarball has paths that clash on a case insensitive file system.
