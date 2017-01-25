From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.5.5 -> 0.6.0 and extract src into JSON
Date: Wed, 25 Jan 2017 12:52:57 +0000
Message-ID: <21516.rc97771489@nixpkgs.nixlore.dev>
In-Reply-To: <21516.rc97766174@nixpkgs.nixlore.dev>
References: <21516@nixpkgs.nixlore.dev> <21516.rc97766174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21516#discussion_r97771489
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gup/build.nix.gup b/pkgs/development/tools/build-managers/gup/build.nix.gup
> @@ -0,0 +1,6 @@
> +#!/bin/bash
> +set -eu
> +if [ -n "${GUP_TARGET:-}" ]; then
> +	gup --always
> +fi
> +curl -LSs -o "$1" https://raw.githubusercontent.com/timbertson/gup/master/nix/gup-python.nix

I could possibly do something more complex to get the branch that's just been updated, but practically speaking I'll always be updating to the latest release. If I ever need to update to an old release for some reason, I'd have to fix this up (although the .nix file doesn't change that much between versions anyway, so it still might not matter)
