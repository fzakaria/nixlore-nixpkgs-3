From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Replace uses of splitString for splitting version strings
Date: Tue, 24 Sep 2019 09:32:37 +0000
Message-ID: <69345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69345
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from the splitString docstring:

   > NOTE: this function is not performant and should never be used.

This replaces trivial uses of splitString for splitting version
strings with the (potentially builtin) splitVersion.

I believe all the substitutions to be equivalent but have yet to verify.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69345
base-commit: 458a7885c88e538568519a69c6297064db92e5cc
