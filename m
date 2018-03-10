From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Sat, 10 Mar 2018 09:54:10 +0000
Message-ID: <36682.c372017842@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682#issuecomment-372017842
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>is it described somewhere, how to do these updates?

My specific updater is described in 
pkgs/build-support/upstream-updater/update-walker.txt

>there doesn't seem to be many packages with updateWalker=true.

It works only for packages where homepage/downloadPage is set and always
contains a direct link to the latest tarball, and the version in the 
package is specified separately. `.upstream` files for the same tool are
more flexible.

>Could it be used for more packages?

I think in general `updateScript` attribute has the best chance to 
become the dominating approach. I think this is invoked via
maintainers/scripts/update.nix
see also 
pkgs/tools/package-management/nix-update-source/default.nix
and
pkgs/os-specific/linux/tp_smapi/defailt.nix
pkgs/os-specific/linux/tp_smapi/update.nix
for a usage example and
pkgs/development/libraries/safefile/default.nix
for a hybrid approach of using my update-walker as updateScript.
