From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Wed, 30 Oct 2019 22:25:31 +0000
Message-ID: <71578.c548138658@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-548138658
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
let
  oldBazelPkgs = import (builtins.fetchTarball {
  name = "nixos-old-bazel";
  url = https://github.com/nixos/nixpkgs/archive/<commit with old bazel>.tar.gz;
  # Hash obtained using `nix-prefetch-url --unpack <url>`
  sha256 = <some hash>;
}) {};
in 
self: super: {
  inherit (oldBazelPkgs) bazel bazel-buildtools bazel-deps bazel-remote bazel-watcher;
}
```
I haven't tested this, but I don't seem why it wouldn't work
