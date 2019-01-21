From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 4.9 -> 4.10
Date: Mon, 21 Jan 2019 02:32:21 +0000
Message-ID: <54390.c455930334@nixpkgs.nixlore.dev>
In-Reply-To: <54390@nixpkgs.nixlore.dev>
References: <54390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54390#issuecomment-455930334
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, [this broke `nixpgks.tarball`](https://hydra.nixos.org/build/87689824) due to the missing i686-linux source, which isn't available upstream.

```
checking Nixpkgs on i686-linux
error: while querying the derivation named 'eclipse-platform-4.10':
while evaluating the attribute 'src' of the derivation 'eclipse-platform-4.10' at /build/source/pkgs/stdenv/generic/make-derivation.nix:185:11:
attribute 'i686-linux' missing, at /build/source/pkgs/applications/editors/eclipse/build-eclipse.nix:5:15
build time elapsed:  0m0.107s 0m0.127s 0m19.143s 0m2.722s
```

I do not know how to fix it properly; it looks like it would need to be fixed in `pkgs/applications/editors/eclipse/build-eclipse.nix` to *somehow* do the right thing when there's no source available.
