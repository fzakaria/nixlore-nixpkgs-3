From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [r19.03] ghostscript: catch up with many CVE patches
Date: Wed, 04 Mar 2020 07:53:35 +0000
Message-ID: <75121.rc387497292@nixpkgs.nixlore.dev>
In-Reply-To: <75121.patch.10e090428b12@nixpkgs.nixlore.dev>
References: <75121@nixpkgs.nixlore.dev> <75121.patch.10e090428b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75121#discussion_r387497292
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -51,6 +51,37 @@ stdenv.mkDerivation rec {
>        url = "http://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=d3537a54740d78c5895ec83694a07b3e4f616f61";
>        sha256 = "1hr8bpi87bbg1kvv28kflmfh1dhzxw66p9q0ddvbrj72qd86p3kx";
>      })
> +    ./9.26-CVE-2019-3835-part-1.patch

So why did you use `fetchpatch` for some patches and local files for other patches?
