From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo (Rust) is a very old version v0.13.0-nightly
Date: Mon, 09 Dec 2019 07:14:30 +0000
Message-ID: <75333.c563097248@nixpkgs.nixlore.dev>
In-Reply-To: <75333@nixpkgs.nixlore.dev>
References: <75333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75333#issuecomment-563097248
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where are you getting that version from? Are you accidentally using an old overlayed package, or picking it from an ancient channel?

```sh
$ nix-shell -I nixpkgs=channel:nixos-19.09 -p cargo --run 'cargo -vV' 
cargo 1.37.0
release: 1.37.0

$ nix-shell -I nixpkgs=channel:nixos-unstable -p cargo --run 'cargo -vV'
cargo 1.39.0
release: 1.39.0
```
