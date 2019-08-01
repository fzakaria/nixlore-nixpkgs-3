From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Thu, 01 Aug 2019 13:32:10 +0000
Message-ID: <65724.rc309697301@nixpkgs.nixlore.dev>
In-Reply-To: <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.patch.701c788c3fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r309697301
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    ++ lib.optionals pythonSupport [python37Packages.python python37Packages.cffi]
> +    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ]
> +  ;
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +
> +  # Set the Epoch to 1980; otherwise the Python wheel/zip code 
> +  # gets very angry SOURCE_DATE_EPOCH=315532800;

see `ensureNewerSourcesForZipFilesHook`
