From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv dns broken when hosts resolv.conf is a symlink
Date: Sun, 07 Apr 2019 14:50:07 +0000
Message-ID: <59086.c480596936@nixpkgs.nixlore.dev>
In-Reply-To: <59086@nixpkgs.nixlore.dev>
References: <59086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59086#issuecomment-480596936
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code [here](https://github.com/NixOS/nixpkgs/blob/5e5e57c5728722450091160b2b0dbf53a311b230/pkgs/build-support/build-fhs-userenv/env.nix#L87) assumes that all files referenced are _not_ symlinks. Its not trivial to fix however, because the paths the links refer to don't exist at the time the etcPkg derivation is build, so it can't just look up the real paths.
