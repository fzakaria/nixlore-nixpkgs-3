From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS services that depend on Go binaries need to be updated after #16017
Date: Sun, 12 Jun 2016 17:20:26 +0000
Message-ID: <16181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16181
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS services that depend on `Go` binaries are now broken (eg [etcd](http://hydra.nixos.org/build/36789129/nixlog/40#line-860)) after https://github.com/NixOS/nixpkgs/pull/16017. This is because the attribute path for binaries has now changed. For example `pkgs.etcd` should now be `pkgs.etcd.bin`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16181
