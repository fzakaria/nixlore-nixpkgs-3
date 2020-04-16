From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Thu, 16 Apr 2020 05:46:36 +0000
Message-ID: <85334.rc409296177@nixpkgs.nixlore.dev>
In-Reply-To: <85334.rc409270030@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev> <85334.rc409270030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#discussion_r409296177
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -220,6 +218,10 @@ in stdenv.mkDerivation {
>  
>    doCheck = false; # fails a bunch of tests
>  
> +  preInstall = ''
> +    export DESTDIR=/

No, it wasn't, and by setting it, we can avoid having to patch things inside the build system manually (see the removed patches in https://github.com/NixOS/nixpkgs/pull/85334/commits/0465dd7b85e3cf6f63f405df2ce66b1b901d4b36).
