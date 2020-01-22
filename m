From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rar2fs: init at 1.28.0
Date: Wed, 22 Jan 2020 13:10:39 +0000
Message-ID: <78189.rc369549336@nixpkgs.nixlore.dev>
In-Reply-To: <78189.patch.04bf042e2f57@nixpkgs.nixlore.dev>
References: <78189@nixpkgs.nixlore.dev> <78189.patch.04bf042e2f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78189#discussion_r369549336
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rar2fs/default.nix b/pkgs/tools/filesystems/rar2fs/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  unrar-src = fetchurl {
> +    url = "https://www.rarlab.com/rar/unrarsrc-5.8.5.tar.gz";
> +    sha256 = "0abvz6vv8kr416fphysfbwgxc6hyf1bpnd0aczfv7j3vc8x949d7";
> +  };
> +
> +in
> +
> +stdenv.mkDerivation {

You can use `stdenv.mkDerivation rec {` here (`rec` being the important change) and move `version` and `unrar-src` into the set below to avoid the `let ... in` (since you inherit both attributes anyway).
