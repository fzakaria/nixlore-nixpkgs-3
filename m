From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enh/boost with numpy extension
Date: Tue, 12 Dec 2017 08:14:36 +0000
Message-ID: <32414.rc156294404@nixpkgs.nixlore.dev>
In-Reply-To: <32414.rc155570409@nixpkgs.nixlore.dev>
References: <32414@nixpkgs.nixlore.dev> <32414.rc155570409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32414#discussion_r156294404
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -10,7 +10,7 @@
>  , enablePIC ? false
>  , enableExceptions ? false
>  , enablePython ? hostPlatform == buildPlatform
> -, enableNumpy ? false, numpy ? null
> +, enableNumpy ? true

Numpy doesn't seem to end up in the closure, so that's good. Its just needed during build-time.

Older versions do not require `numpy`, so can you put this in the function call of `1.65.nix`.
