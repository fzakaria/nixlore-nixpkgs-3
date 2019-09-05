From: "Jason Miller" <jasom@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond: fix segfault
Date: Thu, 05 Sep 2019 04:07:23 +0000
Message-ID: <68127.patch.7b96fdf2c687@nixpkgs.nixlore.dev>
In-Reply-To: <68127@nixpkgs.nixlore.dev>
References: <68127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68127/commits/7b96fdf2c68731c4ac426e0557f19e7573a5b928
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When built with GCC>=6.0 current stable lilypond requires
-fno-delete-null-pointer or it may segfault.

Unstable lilypond no longer relies on "this" being allowed to be null, so does
not need this change.

Upstream bug: https://sourceforge.net/p/testlilyissues/issues/4814/

Sample input to reproduce issue:

```
\version "2.18.2"

\new Staff {
    f8( e~ e2.) |
}
```
---
 pkgs/misc/lilypond/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index f312cce19d74..a1936d972caf 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation rec{
     sed -re 's%("[$]exe" --version .*)([|\\] *$)%\1 | sed -re "s@/nix/store/[a-z0-9]{32}-@@" \2%' \
       -i configure
 
+    # This next line disables a GCC optimization and can be removed once 2.19 is stable
+    # See https://sourceforge.net/p/testlilyissues/issues/4814/ for more details
+    export CFLAGS="$CFLAGS -fno-delete-null-pointer-checks"
+
     export HOME=$TMPDIR/home
   '';
 
