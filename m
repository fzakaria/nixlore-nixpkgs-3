From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Wed, 23 Dec 2015 22:28:00 +0000
Message-ID: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At runtime, gradle required access to libstdc++.so.6.
The only way I could see to put this in scope is adding an LD_LIBRARY_PATH prefix/suffix in the makeWrapper command.

It is curious that this change did not seem necessary on my old laptop.
The fresh NixOS installation requires this change for all gradle versions.

If somebody has a better alternative, you are more than welcome to contribute. I simply need gradle and this is fixing the issue for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11915
base-commit: 77affc495f514ac81343c10c92340c64ba6a3437
