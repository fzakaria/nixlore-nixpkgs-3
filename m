From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config should ensure that nix.nrBuildUsers >= autodetected nix.maxJobs
Date: Thu, 08 Jan 2015 10:20:10 +0000
Message-ID: <5637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5637
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My computer supports 12 hardware threads (6 core CPU + hyperthreading). This lead to nixos-generate-config producing a hardware-configuration.nix containing `nix.maxJobs = 12;`. `nix.nrBuildUsers` defaults to 10, so this produced a configuration which fails to complete large builds without "-j 10".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5637
