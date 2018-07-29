From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Sun, 29 Jul 2018 11:25:44 +0000
Message-ID: <44148.rc205969918@nixpkgs.nixlore.dev>
In-Reply-To: <44148.patch.bcf59b9b514b@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.patch.bcf59b9b514b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r205969918
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/javacard-devkit/default.nix b/pkgs/development/compilers/javacard-devkit/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    name = "java_card_kit-${underscoreVersion}-linux.zip";
> +    url = downloadUrl;
> +    sha256 = "1rzkw8izqq73ifvyp937wnjjc40a40drc4zsm0l1s6jyv3d7agb2";
> +  };
> +
> +  nativeBuildInputs = [ unzip makeWrapper ];
> +
> +  unpackPhase = "true";

Something like this with `oraclejdk8` in `nativeBuildInputs` should unpack the nested Zip file:

```nix
{
  # ...
  sourceRoot = ".";
  zipPrefix = "java_card_kit-${underscoreVersion}";
  unpackCmd = ''
    unzip -p "$curSrc" "$zipPrefix/$zipPrefix-rr-bin-linux-do.zip" | jar x
  '';
  # ...
}
```

Setting `sourceRoot` to `.` prevents unpackPhase from bailing out due to multiple directories.
