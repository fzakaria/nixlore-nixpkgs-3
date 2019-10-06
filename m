From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formatter: init at 0.3.0
Date: Sun, 06 Oct 2019 14:44:04 +0000
Message-ID: <70512.r297842523@nixpkgs.nixlore.dev>
In-Reply-To: <70512@nixpkgs.nixlore.dev>
References: <70512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70512#pullrequestreview-297842523
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The README.md mentions that it needs `hfsprogs` but it doesn't need it at build-time.

It actually needs various executable formatters to be in PATH
https://github.com/Djaler/Formatter/blob/master/src/Objects/DeviceFormatter.vala#L64
`mkfs.ext4` etc.

What we prefer to do is to create patches like
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/orca/fix-paths.patch

for this.

A breakdown of how you can do this is like the following
1. clone https://github.com/Djaler/Formatter
2. checkout repo to the release tag
3. patch calls to [mkfs.*](https://github.com/Djaler/Formatter/blob/master/src/Objects/DeviceFormatter.vala#L79) to placeholders like `@fat@` so `substituteAll` can replace them.
Here's the documentation on `substituteAll`:
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L778
* https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/substitute
(not well documented if you can tell :smile: )
4. `git diff @ > path_in_nixpkgs/fix-paths.patch`
5. Use the builder function in the expression
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/orca/default.nix#L23

We basically do `substituteAll` on the patch which then gets applied.
