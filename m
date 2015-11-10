From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antBuild doesn't call the standard pre/post hooks
Date: Tue, 10 Nov 2015 02:31:40 +0000
Message-ID: <10931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10931
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stared at it for a while wondering my `preBuild` wasn't getting called before realizing that it was overriding `buildPhase` without calling `runHook preBuild` and friends. Doesn't seem ideal!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10931
