From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 09:27:33 +0000
Message-ID: <82939.rc399134103@nixpkgs.nixlore.dev>
In-Reply-To: <82939.patch.70e538893cea@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.patch.70e538893cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399134103
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mediastreamer/msopenh264.nix b/pkgs/development/libraries/mediastreamer/msopenh264.nix
> @@ -4,28 +4,36 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "mediastreamer-openh264";
> -  version = "1.2.1";
> +  # Using master branch for linphone-desktop caused a chain reaction that many
> +  # of its dependencies needed to use master branch too.
> +  version = "unstable-2020-03-03";
>  
>    src = fetchurl {

use fetchFromGitLab
