From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Tue, 21 Apr 2015 14:19:57 +0000
Message-ID: <7446.c94811497@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-94811497
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we can do here is changing callPackage slightly, which is doable. Instead of looking up only in `pkgs` it would look up also `config`. This leads to an easy to implement and clean solution in my opinion, that both leverages global and per-package override.

**Implementation**
1. All the packages would have non-optional config flags, like `{ ..., fooSupport, .. }`
2. There must be a default nixpkgs config with `fooSupport = true/false;`. That not only helps document config flags, but also have a consistent naming _and_ choice across all packages by default.
3. Then callPackage would first look into pkgs for feeding inputs, of course, and then also config. The `newScope` calls would extend pkgs but retain config.

**Usage**

In top-level you'd have `config.fooSupport = true; pkg = callPackage ./mypkg.nix { };`.

In mypkg.nix you'd have `{ ..., fooSupport, ... }:`.
