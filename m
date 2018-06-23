From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: make added libs optional
Date: Sat, 23 Jun 2018 01:54:44 +0000
Message-ID: <42411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42411
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some linker configurtions have issues when you give it a library that
it’s not expecting. This seems to happen most often in cross
compilation for some reason. We now add a global option to disable
this behavior:

>  $dontAddLibs

When set to non-empty, this will prevent Nix setup hooks from adding
"compatibility" libraries. Because certain libc’s will not need these
compatiblity libraries, we have two other variables that control
adding libintl & libiconv.

>  $dontAddLibiconv
>  $dontAddLibintl

These will be set when compiling with Glibc & Musl which already have
their own version bundled. You can also set them manually in your
derivation to disable the behavior.

###### Motivation for this change

This was created in response to issues I had with libiconv & the Android NDK in #42333.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42411
base-commit: 48110c12956cdccc9aab638a489d2c96511fc41a
