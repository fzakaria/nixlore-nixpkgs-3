From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Julia compiler is missing zlib in LD_LIBRARY_PATH
Date: Sat, 19 Mar 2016 14:20:26 +0000
Message-ID: <14049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14049
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`using GZip` in julia causes a libz not found error. Gzip uses dlopen("libz") to load zlib. Gzip is used by popular libraries like Gadfly.

Imo zlib should be added to LD_LIBRARY_PATH.

P.S. I think I am misunderstanding a key concept. Am I supposed to have to recompile julia anytime I try to use a julia package that has a C dependency?

P.S.S Never mind - sry for the spam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14049
