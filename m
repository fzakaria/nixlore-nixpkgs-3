From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Changing setup.sh so it can load impure things from the fs
Date: Mon, 24 Dec 2012 12:41:59 +0000
Message-ID: <228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal of this change is to make setup.sh check /niximpure/impure.sh. That script will be sourced if it exists.

The main use I see of it is that, based on PATH, it can override PATH to include 'distcc' callable gcc/cc/c++/g++. This can make builds easier in slow machines like arm, mips, ... And yet get the same hashes as if they were built without any distcc.

The same can be said about ccache; ccache can be of big help, for example, if builds have to be repeated often. It can belp in big kernel builds, for example, where maybe many objects are repeated from previous builds.

I'm currently using the script in the Raspberry Pi, with a distcc server on a Core2Duo, with nixpkgs-built cross-compilers targeted at the Pi (same versions as the Pi native compilers from bootstrap-tools and next). The impure.sh takes care in choosing the proper distcc based on the compiler version found in PATH.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228
base-commit: 636722eb93699d17c032c8734a2e1eda6453a4ff
