From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperkit: init at 0.20190201
Date: Fri, 26 Jul 2019 03:46:13 +0000
Message-ID: <65357.rc307578562@nixpkgs.nixlore.dev>
In-Reply-To: <65357.rc307356871@nixpkgs.nixlore.dev>
References: <65357@nixpkgs.nixlore.dev> <65357.rc307356871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65357#discussion_r307578562
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperkit/default.nix b/pkgs/applications/virtualization/hyperkit/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, lib, fetchFromGitHub
> +, Hypervisor, vmnet, SystemConfiguration
> +, xpc, libobjc, dtrace
> +}:
> +
> +let
> +  # Make sure to keep those in sync

The tool's `--version` option includes both in its response.  [The Makefile uses git to determine them dynamically](https://github.com/moby/hyperkit/blob/master/Makefile#L1-L2), but you can see the prePatch phase below which removes that usage.

But we could just use `v${version}` for both and make it impossible for the version and rev to fall out of sync.
