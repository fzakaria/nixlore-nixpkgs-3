From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Wed, 21 Aug 2019 22:32:21 +0000
Message-ID: <67187.rc316430023@nixpkgs.nixlore.dev>
In-Reply-To: <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev> <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#discussion_r316430023
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "sha256:0ky0dcv1w1jn1cjn3819aq9xyd2wg80aagf2flxmd916flgr9zjl";
> +  };
> +
> +  makeTarget = "tiledb";
> +
> +  outputs = ["out"];
> +
> +  nativeBuildInputs = [clang-tools doxygen  gtest];

whitespace, and add cmake
```suggestion
  nativeBuildInputs = [ clang-tools cmake doxygen  gtest ];
```
