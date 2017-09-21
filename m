From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CLion uses wrong JDK
Date: Thu, 21 Sep 2017 16:26:09 +0000
Message-ID: <29645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29645
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Wrapper scripts for JetBrains projects setup a special environmental variable to select JDK used by the product. Unfortunately, the variable used for CLion (`CLION_JDK`) is wrong, it should be `CL_JDK`.

`CL_JDK` is "documented" here https://blog.jetbrains.com/clion/2015/03/clion-eap-news-cmake-features-and-bug-fixes/ and I can confirm that for 2017.2 nothing has changed.

The line in nixpgks where the env var is set is this: https://github.com/NixOS/nixpkgs/blob/5f328b33abefca6bedd8b204a752c27318af4348/pkgs/applications/editors/jetbrains/common.nix#L71, and `hiName` is determined here: https://github.com/NixOS/nixpkgs/blob/5f328b33abefca6bedd8b204a752c27318af4348/pkgs/applications/editors/jetbrains/common.nix#L9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29645
