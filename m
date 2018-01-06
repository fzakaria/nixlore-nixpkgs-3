From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercollider: added alsaLib as dependency, req. for MIDI on Linux
Date: Sat, 06 Jan 2018 04:48:56 +0000
Message-ID: <33262.rc160017632@nixpkgs.nixlore.dev>
In-Reply-To: <33262.patch.b1aeaaa9a549@nixpkgs.nixlore.dev>
References: <33262@nixpkgs.nixlore.dev> <33262.patch.b1aeaaa9a549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33262#discussion_r160017632
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -24,10 +26,12 @@ stdenv.mkDerivation rec {
>      -DSC_EL=${if useSCEL then "ON" else "OFF"}
>    '';
>  
> -  nativeBuildInputs = [ cmake pkgconfig qttools ];
> +  nativeBuildInputs = [cmake pkgconfig qttools ]

Restore space after `[`.
