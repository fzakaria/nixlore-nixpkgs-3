From: "kojiromike" <kojiromike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell uses hobbled bash in user PATH
Date: Tue, 06 Jun 2017 15:47:07 +0000
Message-ID: <26427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26427
X-GitHub-Login: kojiromike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nix-shell adds a bunch of paths to PATH. Among other things, the path for bash is not a healthy user bash, but one from /etc/nix/nix.conf build-sandbox-paths. That bash has many features disabled and is not usable by a regular user.

### Steps to reproduce

Look at your /etc/nix/nix.conf build-sandbox-paths for the path to bash.
Look at your PATH - verify that the build-sandbox-paths bash is not in there.
Enter a nix-shell
Look at your PATH again - verify that the build-sandbox-paths bash is in there.
Run bash in your nix-shell. Check if the 'complete' command or other standard bash features are available.

## Technical details

* System: 17.03.1247.05126bc850 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1247.05126bc850"
* Sandboxing enabled: (can reproduce whether sandboxing is enabled or not)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26427
