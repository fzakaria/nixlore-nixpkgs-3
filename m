From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Fri, 29 May 2026 17:06:16 +0000
Message-ID: <519313.rc3325835772@nixpkgs.nixlore.dev>
In-Reply-To: <519313.patch.dcc4fa683dbb@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.patch.dcc4fa683dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3325835772
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260529170616.yZ7EI7w4skcBqbQtjCbFIZn45eB1ufMYS1LNNS5VU2c@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
> @@ -19,10 +19,14 @@ stdenv.mkDerivation {
>  
>    src =
>      if open then
> -      fetchFromGitHub {
> +      fetchFromGithubOrNvidia {

This will break all existing hashes for `mkDriver`. I'd hesitant to accept such a large breaking change
