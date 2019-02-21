From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using connman with iwd is impossible due to incorrect assertion
Date: Thu, 21 Feb 2019 04:10:01 +0000
Message-ID: <56125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56125
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

connman built with iwd: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/connman/default.nix#L47
But module contains assertion that returns error when wpa_supplicant is disabled (enabling iwd disables wpa_supplicant): https://github.com/NixOS/nixpkgs/blob/63a09881b674e35a7e7a64951cd4b0f7e58be685/nixos/modules/services/networking/connman.nix#L76

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56125
