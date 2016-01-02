From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ati-drivers : Fix some paths in ati_unfree
Date: Sat, 02 Jan 2016 13:56:45 +0000
Message-ID: <12089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12089
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hopefully closes https://github.com/NixOS/nixpkgs/issues/11740
The commit removes two empty paths to libX11.so.6 in two files where it was duplicated
and adds the path to libstdc++ in some others. Each file was checked using ldd
https://github.com/NixOS/nixpkgs/pull/11817 can be rejected if this commit is taken instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12089
base-commit: 181556f977ee026c02d79b6a8d2ab393b0cc1913
