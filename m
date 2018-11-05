From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: enable qtwayland
Date: Mon, 05 Nov 2018 21:52:46 +0000
Message-ID: <49806.rc230926963@nixpkgs.nixlore.dev>
In-Reply-To: <49806.patch.4d26a57d50d8@nixpkgs.nixlore.dev>
References: <49806@nixpkgs.nixlore.dev> <49806.patch.4d26a57d50d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49806#discussion_r230926963
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/falkon/default.nix b/pkgs/applications/networking/browsers/falkon/default.nix
> @@ -21,8 +24,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      libpthreadstubs libxcb libXdmcp
> +    qtsvg qttools qtwebengine qtx11extras qtwayland

this should just be added on stdenv.isLinux
