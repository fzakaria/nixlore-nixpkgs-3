From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv-3.1: get ippicv from the nix store
Date: Mon, 23 Jan 2017 21:17:51 +0000
Message-ID: <22074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22074
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If ippicv can't be found in the directory `3rdparty/ippicv/downloads/${platform}-${md5}` it [will be downloaded](https://github.com/opencv/opencv/blob/3.1.0/3rdparty/ippicv/downloader.cmake#L62) instead. Commit 7fedbe7 accidentally swapped the md5 with the sha256 causing ippicv to be downloaded each time opencv gets build. This patch fixes that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22074
base-commit: df89b9b9e98d6cd7a1ab7bf3532ff5f79b7ffa57
