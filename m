From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_ghcjsHEAD:_don=E2=80=99t_just_copy_&_replace,_reuse?= =?utf-8?q?_same_code?=
Date: Thu, 17 Nov 2016 12:12:24 +0000
Message-ID: <20493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20493
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The HEAD file was just copied over and a few hashes replaced.
Most of these hashes were already function arguments anyway, so no reason to not
abstract over that.

`ghcjsHEAD` builds, it needs a rebuild because the `ghcjs-prim` build input is set to `null` instead of missing (my guess).

cc @TravisWhitaker @ryantrinkle

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20493
base-commit: cf598aeae922e82d8ba4b2e418595f465067074d
