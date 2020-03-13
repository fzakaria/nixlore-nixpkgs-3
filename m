From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folding@home: 6.02 -> 7.5.1
Date: Fri, 13 Mar 2020 19:56:11 +0000
Message-ID: <82192.rc392438961@nixpkgs.nixlore.dev>
In-Reply-To: <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
References: <82192@nixpkgs.nixlore.dev> <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82192#discussion_r392438961
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/viewer.nix b/pkgs/applications/science/misc/foldingathome/viewer.nix
> @@ -0,0 +1,58 @@
> [...]
> +, gcc-unwrapped
> +, libGL
> +, libGLU
> +, makeWrapper
> +, zlib
> +}:
> +let
> +  majMin = "7.5";

for consistency
```suggestion
  majMin = stdenv.lib.versions.majorMinor version;
```
