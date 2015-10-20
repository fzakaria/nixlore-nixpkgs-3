From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] steam-runtime: build using new Runtime build system
Date: Tue, 20 Oct 2015 14:20:47 +0000
Message-ID: <10498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10498
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a followup to https://github.com/NixOS/nixpkgs/pull/8299 which I've decided to move into a separate PR. This is a new Runtime derivation which instead of downloading a runtime from Steam servers builds it using (patched) native Runtime build system.

The big upside of this is that we get the latest up-to-date runtime. One can also build Beta or Debug runtimes, which sounds very nice to have. The downside is downloading time -- you need to get all the Runtime packages from Steam repositories, and this takes time. Building Runtime for one architecture takes 2 minutes now, majority of this time spent in downloading.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10498
base-commit: c0a963e3cc6bd9c049f6db198a6acf92ee795e4e
