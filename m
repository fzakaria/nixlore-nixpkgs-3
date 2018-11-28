From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Wed, 28 Nov 2018 11:12:58 +0000
Message-ID: <50218.c442410631@nixpkgs.nixlore.dev>
In-Reply-To: <50218@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#issuecomment-442410631
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state: I've submitted a patch to `bazel-gazelle` to make the helper build tools deterministic (https://github.com/bazelbuild/bazel-gazelle/pull/382) which has been merged, but that's not sufficient; I'm currently chasing down some Nix paths in the dependency output. Most of them are local configuration from the environment, and we can just remove them (`rm -rf $out/local_config*`), but there's one particular problem that I'm running into:

Our Go compiler has patches[\[1\]](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/1.11.nix#L83-L84)[\[2\]](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/1.11.nix#L90) that replace the absolute `/etc/services`, `/etc/protocols`, and `/usr/share/zoneinfo` paths with Nix store paths. This, however, means that we cannot use a Go binary in a fixed-output derivation, since the binary will contain paths from the Nix store and thus the fixed-output hash will change if those paths ever do. Anyone have any idea what we normally do in cases like this?  Or should we just assume that this particular problem is a lost cause, and find some other way of building these binaries?

(also, holy hell is this rapidly turning into something more complicated than I'd originally expected :stuck_out_tongue:)
