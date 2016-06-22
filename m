From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong shell in /etc/passwd for isNormalUser = false
Date: Wed, 22 Jun 2016 16:43:00 +0000
Message-ID: <16428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16428
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Users with `isNormalUser = false` have the shell `/nix/store/6xfli9pns0cjwb1fi8kh21fd33jbrwq4-shadow-4.2.1` but should have something like `/run/current-system/sw/bin/nologin`.  One result of this issue is that these users can't create forward-only SSH sessions.
### Steps to reproduce

`grep shadow /etc/passwd`
## Technical details

clever on #nixos found commit 31c158ad453547993095b9425a60697738fdac5d which introduced the issue.
- System: `16.09.git.453086a (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: 453086a15fc0db0c2bc17d98350b0632551cb0fe

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16428
