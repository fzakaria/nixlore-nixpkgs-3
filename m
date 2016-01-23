From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 23 Jan 2016 21:23:12 +0000
Message-ID: <7701.c174223760@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-174223760
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat here's my take on the `outputsToLink` etc. stuff - by removing the `foo.dev.bin == foo.bin` business  (as I discussed on IRC at one point): https://github.com/NixOS/nixpkgs/compare/closure-size...dezgeg:multiout-outputs-to-link

I'm not sure how big implications that would have and didn't really test anything - just that `nix-build nixos/release.nix -A closures.tinyContainer.x86_64-linux` builds and that `result/sw/bin/su` does exist....
