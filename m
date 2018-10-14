From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Sun, 14 Oct 2018 15:26:24 +0000
Message-ID: <45030.rc224996722@nixpkgs.nixlore.dev>
In-Reply-To: <45030.patch.21bb1fa004aa@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev> <45030.patch.21bb1fa004aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#discussion_r224996722
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -23,35 +23,42 @@
>  with stdenv.lib;
>  
>  assert (!libsOnly) -> kernel != null;
> +assert (versionOlder version "391") -> sha256_32bit != null;
> +assert !(versionOlder version "391") -> stdenv.hostPlatform.system == "x86_64-linux";

Some nitpicking: All these parens up to line 25 can be removed, Nix doesn't need them
