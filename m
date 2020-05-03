From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Sun, 03 May 2020 09:42:22 +0000
Message-ID: <84826.c623082692@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-623082692
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I like where this is going. The more data we have in a software-consumable format, the more tooling we can develop around it. After all, software is a force multiplier and we should take advantage of this as much as possible.

To go down your idea, we would start storing a subset of each package registry. The subset would be all the (name, version) tuples dependencies that applications depend on. Eg:
`pkgs/registries/crates.io/<name>-<version>.json`.

(the reason to create separate files is so that loading a single rust application doesn't require to parse all the crates.io dependencies. And it also minimized git merge issues)

Then on the leaf node, on the application level, the lock file would be translated to a list of references to those .json (or .toml or whatever) files.

We would need a tool that automates the creation of those files, and garbage-collects when references to them are being lost.

Once we have that we can start writing tools to push version bounds around. We could, for example, assuming semver, bump tiny versions to compress the dependencies. When a package is marked as insecure it will become easier to bump all the programs that depend on it. ...
