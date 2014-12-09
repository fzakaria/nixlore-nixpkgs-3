From: "prikhi" <prikhi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dina-font: fix the installPhase
Date: Tue, 09 Dec 2014 04:35:54 +0000
Message-ID: <5268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5268
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing expression worked fine as a user but seems broken when built by hydra and when in systemEnvironment:
https://hydra.nixos.org/build/17703539/log

I'm not sure why, but hopefully defining the function in the installPhase will fix it?

Is there an easy way to include my ~/.nix-defexpr/ (which has my nixpkgs repo) in the packages searched for systemEnvironment.pkgs?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5268
base-commit: 7930abd1a5db6a4d72d15798ba086bc0cc850c7f
