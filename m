From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: expose fetchcargo in rustPlatform?
Date: Wed, 15 May 2019 02:39:57 +0000
Message-ID: <61528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61528
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building my external Rust projects for embedded systems using Nix, I find myself having to copy-paste the ``fetchcargo.nix`` file from nixpkgs into every project's repository.

I could import it with ``<nixpkgs/pkgs/build-support/rust/fetchcargo.nix>``, but this does not play nice with the common coding pattern ``pkgs ? import <nixpkgs>`` which allows overriding ``pkgs``.

Is there opposition to making it accessible e.g. as ``pkgs.rustPlatform.fetchcargo``?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61528
