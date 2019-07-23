From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language package management tooling missing hashes
Date: Tue, 23 Jul 2019 10:34:57 +0000
Message-ID: <65275.c514154357@nixpkgs.nixlore.dev>
In-Reply-To: <65275@nixpkgs.nixlore.dev>
References: <65275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65275#issuecomment-514154357
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And while sharing is nice, in practice ruby/node/rust projects very rarely share exactly the same dependency set.

Derivations don't need the exact same dependency set for sharing to be useful though, as long as there are some common dependencies.
IME sharing is very common even cross-projects, especially in `nodejs` where some dependencies are in almost every larger project.

I quickly checked duplication across `gemset.nix` in nixpkgs and this was the result: https://gist.github.com/adisbladis/730b982cc6b1a8013581529639c40ce0 and did a similar check for `buildGoModule` in https://github.com/NixOS/nix/issues/2270#issuecomment-508768325.
