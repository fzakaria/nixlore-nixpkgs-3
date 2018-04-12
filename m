From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtkit fails to build on master
Date: Thu, 12 Apr 2018 13:55:40 +0000
Message-ID: <38848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38848
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Was checking on how Gnome was doing on [trunk-combined](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents), and saw that the latest build had failed due to rtkit.

Did a bisect between a [good hydra build](https://hydra.nixos.org/eval/1447396) and a [bad](https://hydra.nixos.org/eval/1447501) build, and it looks like e4975973546912ce2d4dbc8469194364f4c2bbe6 is the offending commit (#38581).

Hydra log: https://nix-cache.s3.amazonaws.com/log/1r2rsh093nx2gw0w2r9hc384z8pgmaf0-rtkit-0.11.drv

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38848
