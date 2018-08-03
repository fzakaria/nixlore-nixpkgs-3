From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs tarball: using ag alias breaks eval-release.nix check
Date: Fri, 03 Aug 2018 19:28:14 +0000
Message-ID: <44299.c410353134@nixpkgs.nixlore.dev>
In-Reply-To: <44299@nixpkgs.nixlore.dev>
References: <44299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44299#issuecomment-410353134
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative if people think blocking evaluation on aliases is too strong would be to move the ```allowAliases = false``` to make-tarball.nix (https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/make-tarball.nix#L81-L84).

This would mean that all of Nixpkgs would still evaluate, but for the tarball to build it would need to evaluate with ```allowAliases = false;```. I am not sure how closely most people follow the tarball job though, but I think this could solve some concerns.
