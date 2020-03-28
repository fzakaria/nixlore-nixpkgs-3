From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: init at 4.105
Date: Sat, 28 Mar 2020 12:26:23 +0000
Message-ID: <83028.rc399656700@nixpkgs.nixlore.dev>
In-Reply-To: <83028.patch.c0560d180f8c@nixpkgs.nixlore.dev>
References: <83028@nixpkgs.nixlore.dev> <83028.patch.c0560d180f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83028#discussion_r399656700
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vollkorn/default.nix b/pkgs/data/fonts/vollkorn/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "4.105";
> +in fetchzip rec {
> +  name = "vollkorn-${version}";
> +
> +  url = "http://vollkorn-typeface.com/download/vollkorn-4-105.zip";
> +
> +  downloadToTemp = true;
> +  recursiveHash = true;

```suggestion
```
No need to specify those, they are set by default in [fetchzip](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchzip/default.nix#L20).
