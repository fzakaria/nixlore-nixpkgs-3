From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Avoid problematic test case of llvm6 on Android
Date: Sun, 24 Feb 2019 01:50:15 +0000
Message-ID: <56272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56272
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a test case in llvm, introduced by upstream in
https://github.com/llvm-mirror/llvm/commit/12d09b0dedd50fdbdc1c5316373a014519420d10
checks the generated code for the string `and`. When building with Android as
the target platform, this string shows up there, and the tail fails
(erroneously). So we disable this single unit test in this case (by deleting it).

Fixes #56156

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56272
base-commit: 5f2252cc6afc433616f4291215c56dfac28cdc51
