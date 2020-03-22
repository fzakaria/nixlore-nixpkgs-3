From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: dracut: init at 049
Date: Sun, 22 Mar 2020 13:38:53 +0000
Message-ID: <77868.rc396094778@nixpkgs.nixlore.dev>
In-Reply-To: <77868.rc368249370@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev> <77868.rc368249370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868#discussion_r396094778
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +, lz4
> +, lzop
> +, zstd
> +, xz
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "dracut";

Usually `pname` is preferred and if that's used without `name`, `mkDerivation` and all it's friends create automatically this attribute: `name = "${pname}-${version};"` - this `name` is different then yours.
