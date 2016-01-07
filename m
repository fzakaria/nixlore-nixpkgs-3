From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] replace /usr/bin/python in ansible modules
Date: Thu, 07 Jan 2016 22:12:21 +0000
Message-ID: <12217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12217
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin There are a bunch of python scripts in the ansible modules folder which reference `/usr/bin/python`. This won't work on nixos. Unfortunately just replacing it with a hard-coded path like `/nix/store/...` won't work if the file is copied to a machine and executed remotely, but `/usr/bin/env python` should.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12217
base-commit: fa6ec6b057d69f9d07ce4418aa45757b9a3abe82
