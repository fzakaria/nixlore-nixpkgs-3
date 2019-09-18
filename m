From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: use runCommand to generate wrapper
Date: Wed, 18 Sep 2019 20:43:52 +0000
Message-ID: <69045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69045
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the unnecessary compiler build dependency. We also set

    preferLocalBuild = true;
    allowSubstitutes = false;

to not farm out the build on a remote builder or bother with trying to find a binary substitution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69045
base-commit: c28659e2fbe37841bf2528a79759d13bf6ce87ef
