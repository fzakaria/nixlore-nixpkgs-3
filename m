From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.muffin: init at 4.4.2
Date: Wed, 18 Mar 2020 12:47:51 +0000
Message-ID: <78117.rc394319856@nixpkgs.nixlore.dev>
In-Reply-To: <78117.patch.d2e24da576bc@nixpkgs.nixlore.dev>
References: <78117@nixpkgs.nixlore.dev> <78117.patch.d2e24da576bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78117#discussion_r394319856
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1kzjw4a5p69j8x55vpbpn6gy8pkbbyii6kzw2nzbypmipgnnijw8";
> +  };
> +
> +  patches = [
> +    # backport patch that disables wayland components via build flags
> +    (fetchpatch { # https://github.com/linuxmint/muffin/pull/548#issuecomment-578316820

The comment pattern was slightly weird.

```suggestion
    # backport patch that disables wayland components via build flags
    # https://github.com/linuxmint/muffin/pull/548#issuecomment-578316820
    (fetchpatch {
```
