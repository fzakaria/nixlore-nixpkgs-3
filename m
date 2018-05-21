From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Stop requiring the nixpkgs symlink in NixOS channel tarballs
Date: Mon, 21 May 2018 20:41:41 +0000
Message-ID: <40892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40892
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally I'd like the whole `nixos`/`nixpkgs` channel distinction to disappear, but this is a step along that path. After a while being in this state, we can stop creating the magic `nixpkgs -> .` symlink inside our `nixos` channel tarballs and simplify that whole mess a bit.

###### Motivation for this change

The distinction between `nixos` and `nixpkgs` as channels has been confusing for a long time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40892
base-commit: 2a5b2550f38afc92dfe33acb0e9d3c20a139f941
