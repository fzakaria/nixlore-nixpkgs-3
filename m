From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 03:00:53 +0000
Message-ID: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This sets some new variables in make-derivation for cross compiling with CMAKE. Here is the list:

- CMAKE_SYSTEM_NAME
- CMAKE_SYSTEM_PROCESSOR
- CMAKE_SYSTEM_VERSION
- CMAKE_HOST_SYSTEM_NAME
- CMAKE_HOST_SYSTEM_PROCESSOR
- CMAKE_HOST_SYSTEM_VERSION

To do this, we need to start keeping track of uname values, respectively:

- uname -s (stdenv.buildPlatform.uname.system)
- uname -p (stdenv.buildPlatform.uname.processor)
- uname -r (stdenv.buildPlatform.uname.release)

We don't really have a way to get the last one, so leave it null for now.

Also remove some old hacks setting CMAKE_SYSTEM_NAME ad-hoc. And also add some windows doubles (were strangely missing).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48602
base-commit: 9a3e4186644da4029c47335db4fd1b89e7b88880
