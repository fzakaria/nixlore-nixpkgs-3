From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Fix sysctl option merging
Date: Tue, 15 Apr 2014 19:53:46 +0000
Message-ID: <2283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2283
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using pkgs.lib.mkOverride in a sysctl option would throw a bogus error.

Also, if you defined a sysctl multiple times in the same configuration, only
one of the values would be picked up, while the others were silently 
discarded.

This patch should fix both issues. If you define a sysctl multiple times at
your highest defined priority level, you will get a proper error with detailed
location information.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2283
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
