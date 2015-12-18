From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Fri, 18 Dec 2015 00:04:11 +0000
Message-ID: <11740.c165620181@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-165620181
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hacks that you are probably looking for are [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/ati-drivers/builder.sh#L194-L230); using sed to replace paths in binary files is ugly but such is life.

As vcunat said you may need to run patchelf on "$out/lib/dri/fglrx_dri.so" and/or other libs provided by ati, patchelf is already used in builder.sh to fix references to libstdc++ for other libs.
