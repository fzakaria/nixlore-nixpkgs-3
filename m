From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Wed, 23 Nov 2016 16:46:18 +0000
Message-ID: <20656.rc89355907@nixpkgs.nixlore.dev>
In-Reply-To: <20656.patch.74d4d3e4f9be@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev> <20656.patch.74d4d3e4f9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#discussion_r89355907
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -1,78 +1,156 @@
> -{ stdenv, lib, fetchFromGitHub, makeWrapper, pkgconfig, go-md2man
> -, go, containerd, runc
> -, sqlite, iproute, bridge-utils, devicemapper, systemd
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, cmake, pkgconfig
> +, go-md2man, libapparmor, apparmor-parser, libseccomp, git

runc needs git (for the commit hash I guess). I really wish there was another way like what we do for docker/docker but it doesn't seem so…
