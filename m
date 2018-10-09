From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensm: 3.3.20 -> 3.3.21
Date: Tue, 09 Oct 2018 15:23:35 +0000
Message-ID: <47732.rc223749592@nixpkgs.nixlore.dev>
In-Reply-To: <47732.rc223468109@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev> <47732.rc223468109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732#discussion_r223749592
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensm/default.nix b/pkgs/tools/networking/opensm/default.nix
> @@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "bash ./autogen.sh";

You mean in a cross compilation environment? That is a good point. I am not sure how that would be handled. The manual does not mention this case (?) Using `patchShebangs` to patch the build environment is rather common though. In some cases there are bunch of scripts, such that `patchShebangs` seems to be the obvious choice to fix the build env.
