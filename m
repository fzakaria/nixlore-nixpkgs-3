From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to prevent a requireFile derivation from being garbage-collected?
Date: Fri, 20 Oct 2017 14:08:46 +0000
Message-ID: <30609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30609
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have `sqldeveloper` installed, and every time one of its dependencies gets an upgrade nix tries to rebuild it.
If I ran garbage collection since the last build, it will require me to re-download the "requireFile".
Is there a way to tell nix to keep that file around?

### Steps to reproduce

Install package with requireFile, run garbage collection, wait for one of its dependencies to update.

## Technical details

* System: 17.09.1756.c99239bca0 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1756.c99239bca0"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30609
