From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia_x11: fix xorg glx missing lib regression
Date: Tue, 24 Feb 2015 10:39:29 +0000
Message-ID: <6546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6546
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

77986803a63a95505658e942d5e59d78279f1818 moved some code around in the nvidia build script, which caused it to delete some libs instead of moving them, including libglx which meant that xorg loaded without glx extentions, so RIP vidya games. :)

Maintainer: @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6546
base-commit: ee41f35c40e4f9b1727d87f22dff498e32dbbf52
