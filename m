From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor NVidia drivers
Date: Tue, 31 Jan 2017 10:41:50 +0000
Message-ID: <22304.rc98639306@nixpkgs.nixlore.dev>
In-Reply-To: <22304.patch.2fd2fcf54d64@nixpkgs.nixlore.dev>
References: <22304@nixpkgs.nixlore.dev> <22304.patch.2fd2fcf54d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22304#discussion_r98639306
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -0,0 +1,81 @@
> [...]
> +          sha256 = sha256_64bit;
> +        }
> +      else throw "nvidia-x11 does not support platform ${stdenv.system}";
> +
> +    inherit version useGLVND;
> +    inherit (stdenv) system;
> +
> +    outputs = [ "out" ] ++ optional (!libsOnly) "bin";

The convention has been to put the output containing binaries as the first output (it changed at one point).

Also I didn't check too closely, but doesn't splitting to multiple outputs remove the need for all the `libsOnly` logic?
