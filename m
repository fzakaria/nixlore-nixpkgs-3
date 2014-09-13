From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix uses deprecated ghc-pkg package databases
Date: Sat, 13 Sep 2014 11:19:34 +0000
Message-ID: <4062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4062
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC HEAD has removed the ghc-pkg single file configuration databases in favor of the folder databases  initialized via 'ghc-pkg init $dbDir'. This means that nix can't install any packages with GHC HEAD, and it will break when GHC 7.10.1 comes out and we inevitably update. The new folder-style database was added in GHC 6.12, so it shouldn't break anything old to update. I'm writing a solution now..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4062
