From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add non-root temporary FHS chrootenv
Date: Thu, 05 Feb 2015 15:36:01 +0000
Message-ID: <6177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6177
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds `buildFHSUserEnv`, a version of `buildFHSChrootEnv` which uses recent Linux namespaces support in kernel to achieve chrooted FHS environment without root. It uses temporary directory to build an environment (opposed to `ChrootEnv`, which builds a global environment for the system) and destroys it after chrooted program finishes running. Chrooting is done in a Ruby script with several FFI calls (such as `unshare`). This brings better experience for software that doesn't actually need persistent environment between runs, such as Steam -- you can now just run `steam` without any `-chrootenv` preparation. This also splits `buildFHSChrootEnv` into `buildFHSEnv`, which creates actual directory structure, and `chrootFHSEnv`, which makes run scripts for a given environment.

As usual, every naming I've used in this is awful ^_^

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6177
base-commit: 35e333241c4018eaf54aaf588f8189ec4e92807b
