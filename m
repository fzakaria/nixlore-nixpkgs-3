From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] inTreeCargoUpdater: init, use for Rust packages with in-tree source
Date: Sat, 02 Jan 2027 05:45:50 +0000
Message-ID: <607971.rc5120924244@nixpkgs.nixlore.dev>
In-Reply-To: <607971.patch.e6ed91945ccf@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev> <607971.patch.e6ed91945ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971#discussion_r5120924244
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102054550.HsEsW6f3d-E5A_QMbXLnw17flvwjnDitSlHKRggjet0@z>

> diff --git a/pkgs/common-updater/in-tree-cargo-updater.nix b/pkgs/common-updater/in-tree-cargo-updater.nix
> @@ -0,0 +1,73 @@
> [...]
> +        exit 1
> +      fi
> +      new_version="''${BASH_REMATCH[1]}.$(( BASH_REMATCH[2] + 1 ))"
> +
> +      version_line="^\s*version = \"''${old_version//./\\.}\";?$"
> +      for file in "$manifest" "$package_file"; do
> +        if [[ "$(grep --extended-regexp --count "$version_line" "$file")" != 1 ]]; then
> +          echo "Expected exactly one line setting version $old_version in $file" >&2

```suggestion
          echo "Expected exactly one line setting version $old_version in $file" >&2
          echo "Hint: does $file include a literal "'`version = "..."`'"?" >&2
```
