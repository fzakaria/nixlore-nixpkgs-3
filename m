From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: providing ImageMagick support
Date: Tue, 08 Oct 2019 20:58:48 +0000
Message-ID: <70631.c539701669@nixpkgs.nixlore.dev>
In-Reply-To: <70631@nixpkgs.nixlore.dev>
References: <70631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70631#issuecomment-539701669
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I suspect the issue is that "shrink-rpath" is removing imagemagick from the RPATH. A quick fix is to add "dontPatchELF" to the Emacs derivation. PatchELF should skip anything that has the DT_NEEDED flag set. Something must be off with ImageMagick that it doesn't get that flag.

One trick you can do to add imagemagick without recompiling is by setting ```LD_LIBRARY_PATH``` to the imagemagick directory. Something like ```LD_LIBRARY_PATH=$(nix-build '<nixpkgs>' -A imagemagick)/lib```. I've wondered if setting ```LD_LIBRARY_PATH=/run/current-system/sw/lib``` globally would be a good idea? It would probably be controversial and result in bad contamination though.
