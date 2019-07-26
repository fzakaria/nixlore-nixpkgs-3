From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperkit: init at 0.20190201
Date: Fri, 26 Jul 2019 04:01:23 +0000
Message-ID: <65357.rc307580644@nixpkgs.nixlore.dev>
In-Reply-To: <65357.rc307356871@nixpkgs.nixlore.dev>
References: <65357@nixpkgs.nixlore.dev> <65357.rc307356871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65357#discussion_r307580644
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

Actually, I'm wrong, compilation does require a CFLAG `-DVERSION_SHA1`, but I can't tell what it's used for.
```
% result/bin/hyperkit -v
hyperkit: v0.20190201

Homepage: https://github.com/docker/hyperkit
License: BSD
```
