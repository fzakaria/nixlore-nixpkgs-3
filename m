From: "danielzinn" <danielzinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Allowing cuda to use its own thrust library
Date: Mon, 23 Jun 2014 13:14:09 +0000
Message-ID: <3069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3069
X-GitHub-Login: danielzinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If cuda headers are presented to nix in $out/include they are added to future gcc calls via a -isystem flag. However, cuda does not allow kernel calls from template function if these are located in system-headers. We thus move headers from $out/include to $out/usr_include and add a custom hook to add these headers via -I. This allows the cuda thrust libraries to be used.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3069
base-commit: 6edfe3e4705cb846e834ceda7d4f11dd3e1c0542
