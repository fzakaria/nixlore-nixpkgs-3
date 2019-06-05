From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Wed, 05 Jun 2019 11:38:49 +0000
Message-ID: <62708.rc290695653@nixpkgs.nixlore.dev>
In-Reply-To: <62708.patch.803108a1a6b3@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.patch.803108a1a6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r290695653
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    rm $out/lib/beyondcompare/ext/bcompare_ext_kde.amd64.so
> +
> +    find $out -name "bcompare" -exec sed -E -i "s:/usr/lib/beyondcompare:$out/lib/beyondcompare:g" {} \; -exec sed -E -i "s:/bin/bash:/usr/bin/env bash:g" {} \;
> +
> +    # Create symlink bzip2 library
> +    (
> +      cd $out/lib/beyondcompare
> +      ln -s ${bzip2.out}/lib/libbz2.so.1 libbz2.so.1.0

```suggestion
      ln -s ${bzip2.out}/lib/libbz2.so.1 $out/lib/beyondcompare/libbz2.so.1.0
```

Why not in a single line without parentheses?
