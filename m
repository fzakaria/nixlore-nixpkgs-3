From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Sun, 15 Mar 2020 22:32:21 +0000
Message-ID: <82634.c599273866@nixpkgs.nixlore.dev>
In-Reply-To: <82634@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#issuecomment-599273866
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkLib needs to be updated to use `recursiveUpdate`[1] so that `meta.license` doesn't get overwritten.

[1] https://github.com/NixOS/nixpkgs/blob/fbafe7ca64e9ce5dae908c6520035a0355043648/lib/attrsets.nix#L405-L427
