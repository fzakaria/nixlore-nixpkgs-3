From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to add further targets to rustc?
Date: Wed, 02 Oct 2019 09:44:47 +0000
Message-ID: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am playing around with building stuff for `wasm32-unknown-unknown`. Until now I was using the https://github.com/mozilla/nixpkgs-mozilla repository, but I noticed that my experiments also work with `rustc-1.38`, so I don’t actually need nightly. I wanted to change to using nixpkgs proper, but now I get
```
error[E0463]: can't find crate for `core`
  |
  = note: the `wasm32-unknown-unknown` target may not be installed

error: aborting due to previous error
```

With `rustup` I can do
```
rustup target add wasm32-unknown-unknown
```
but what do I have to do to get the same effect when I use `pkgs.rustPlatform.buildRustPackage`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70238
