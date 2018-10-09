From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensm: 3.3.20 -> 3.3.21
Date: Tue, 09 Oct 2018 16:50:06 +0000
Message-ID: <47732.rc223780657@nixpkgs.nixlore.dev>
In-Reply-To: <47732.rc223468109@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev> <47732.rc223468109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732#discussion_r223780657
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensm/default.nix b/pkgs/tools/networking/opensm/default.nix
> @@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "bash ./autogen.sh";

The build env is sandboxed but still using a bash from the nix store, I'm guessing?

I'm not well-versed in cross-compilation matters but I see that one commit on `patch-shebangs.sh` to address cross-compile was then reverted.
In any way the nix function `patchShebangs` will "mask" the complexity and decide what to do when cross-compiling or not.
