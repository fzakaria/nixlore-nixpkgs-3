From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 17:36:36 +0000
Message-ID: <33480.rc160055477@nixpkgs.nixlore.dev>
In-Reply-To: <33480.patch.f8e1635e6d9f@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev> <33480.patch.f8e1635e6d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#discussion_r160055477
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
> @@ -5,6 +5,7 @@ stdenv.mkDerivation {
>  
>    src = kernel.src;
>  
> +  nativeBuildInputs = [ gettext ];
>    buildInputs = [ coreutils pciutils gettext ];

Gettext need not be build input, I'd think?
