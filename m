From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: fix build on darwin
Date: Thu, 14 Nov 2019 13:03:53 +0000
Message-ID: <73379.c553878644@nixpkgs.nixlore.dev>
In-Reply-To: <73379@nixpkgs.nixlore.dev>
References: <73379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73379#issuecomment-553878644
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realized just that output isn't very useful, here's the `--show-trace` output:

```
toonn@terra ~> nix-shell -p mpv --show-trace
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: while evaluating the attribute 'buildInputs' of the derivation 'shell' at /nix/store/4b1b8qzvpp69lb12s3pv9qdz753rwqwj-nixpkgs-20.03pre201329.f1682a7f126/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'buildInputs' of the derivation 'mpv-0.30.0' at /nix/store/4b1b8qzvpp69lb12s3pv9qdz753rwqwj-nixpkgs-20.03pre201329.f1682a7f126/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:191:11:
cannot coerce a function to a string, at /nix/store/4b1b8qzvpp69lb12s3pv9qdz753rwqwj-nixpkgs-20.03pre201329.f1682a7f126/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:191:11
```
