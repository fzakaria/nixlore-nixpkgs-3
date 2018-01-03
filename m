From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: Do not force numpy support from 1.65
Date: Wed, 03 Jan 2018 00:25:36 +0000
Message-ID: <33359.rc159344885@nixpkgs.nixlore.dev>
In-Reply-To: <33359.rc159344439@nixpkgs.nixlore.dev>
References: <33359@nixpkgs.nixlore.dev> <33359.rc159344439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33359#discussion_r159344885
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -11,7 +11,7 @@
>  , enableShared ? !(hostPlatform.libc == "msvcrt") # problems for now
>  , enableStatic ? !enableShared
>  , enablePython ? hostPlatform == buildPlatform
> -, enableNumpy ? false
> +, enableNumpy ? enablePython && stdenv.lib.versionAtLeast version "1.65"

This more directly implements 19dbfb6's description "In order to manipulate Python arrays numpy is needed from boost 1.65 on".
