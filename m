From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: init at 0.9.0
Date: Sun, 28 Jul 2019 07:46:21 +0000
Message-ID: <65475.rc307989812@nixpkgs.nixlore.dev>
In-Reply-To: <65475.patch.b9b75d971f6d@nixpkgs.nixlore.dev>
References: <65475@nixpkgs.nixlore.dev> <65475.patch.b9b75d971f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65475#discussion_r307989812
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    (if pythonSupport then
> +    [
> +      python37Packages.python
> +      python37Packages.cffi
> +    ] else null)
> +  ];
> +  LIBCLANG_PATH = "${llvmPackages_8.libclang}/lib";
> +  PYTHONPATH = if pythonSupport then

if Python is added, then this is not needed
