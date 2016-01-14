From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeonsi card stuck at software rendering
Date: Thu, 14 Jan 2016 10:26:30 +0000
Message-ID: <12380.c171598250@nixpkgs.nixlore.dev>
In-Reply-To: <12380@nixpkgs.nixlore.dev>
References: <12380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12380#issuecomment-171598250
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it doesn't do SW rendering. After reading a [gentoo comment](https://forums.gentoo.org/viewtopic-t-1015000.html?sid=54b9db45ef48cc2eb46dd4f79c9c08e8), I think it shows a lower version because texture floats are disabled. That's so by default because of some patent issues.

You can override the settings by `packageOverrides`, e.g. as in https://github.com/ttuegel/nixos-config/blob/fc382dcd19e7f2ed2e34157de2c85671138b6665/overrides/mesa_drivers.nix but instead of `llvmPackages = ...` you put `enableTextureFloats = true;`.
