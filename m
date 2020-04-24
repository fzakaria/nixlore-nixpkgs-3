From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libarchive does not support zstd
Date: Fri, 24 Apr 2020 19:53:34 +0000
Message-ID: <85957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85957
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While experimenting with zstd I noticed that libarchive is not compiled with zstd support.

I tried to simply add the dependency to libarchive buildInputs, but I noticed the circular dependency.

`libarchive -> zstd -> cmake -> libarchive`

It seems the easiest way is to compile zstd without cmake (it supports compilation via plain make or meson). But there might be other options.

What do you think? @jcumming @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85957
