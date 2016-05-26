From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding checks for linking
Date: Thu, 26 May 2016 12:57:41 +0000
Message-ID: <15720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15720
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ran into 2 issues which I think ought to have been caught automatically :

A built lib is missing some libs from rpath, which can be caught by running ldd in all built objects and looking for not founds, or something similar. For example: https://github.com/NixOS/nixpkgs/issues/14495

A built executable has a rpath point to its own build dir. For example qtox has "/tmp/nix-build-qtox-1.3.0.drv-0/tmp.uuCo2z2lm7/lib" on rpath for @be5b596

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15720
