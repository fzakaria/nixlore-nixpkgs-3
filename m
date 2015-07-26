From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix bazel package
Date: Sun, 26 Jul 2015 20:56:25 +0000
Message-ID: <9008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9008
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

google/bazel@981b7bc1 depends on protobuf-2.5 and won't work with 2.6 (and in
google/bazel@bbe84fe3d upgraded straight to protobuf 3.0.0-alpha3); this commit fixes
the dependency to depend on protobuf2_5 specifically.

The bazel compile.sh needs `which` on the PATH; so this commit adds that
as a dependency.

Since this package didn't have a listed maintainer, I'm claiming it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9008
base-commit: f12065cba6f190289084e973b4a150c05df1bacb
