From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cargo segfaults on master
Date: Sun, 02 Dec 2018 23:42:58 +0000
Message-ID: <51416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51416
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo segfaults while fetching git dependencies. This is due to a change in libgit2 0.26.8. I have upstream issues here: https://github.com/libgit2/libgit2/pull/4732#issuecomment-443452315 and here: https://github.com/rust-lang/cargo/issues/6365 but figured someone might come hunting here. A simple patch is locally reverting libgit2 to 0.26.6 or 0.26.7 - it doesn't involve many rebuilds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51416
