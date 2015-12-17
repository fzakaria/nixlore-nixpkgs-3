From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix the mime database generation
Date: Thu, 17 Dec 2015 12:14:21 +0000
Message-ID: <11785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11785
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if only one package (for example: shared-mime-info) provides mime data, then $out/share/mime/packages is a symlink into it, which is read-only, causing the mime-database to not generate

this change resolves the issue and fixes a large portion of xfce

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11785
base-commit: 8c1770769fb2f68b881c3d1abbe9b43dde114510
