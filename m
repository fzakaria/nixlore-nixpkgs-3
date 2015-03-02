From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] pypy: trivial change to trigger rebuild
Date: Mon, 02 Mar 2015 08:17:49 +0000
Message-ID: <6626.patch.6d99bcdd89b7@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/6d99bcdd89b70be20c2394d7e163a4eaed3a6ac9
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/pypy/2.4/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/pypy/2.4/default.nix b/pkgs/development/interpreters/pypy/2.4/default.nix
index 5f00950a9589..2c70f6f556c8 100644
--- a/pkgs/development/interpreters/pypy/2.4/default.nix
+++ b/pkgs/development/interpreters/pypy/2.4/default.nix
@@ -64,6 +64,7 @@ let
        export TERMINFO="${ncurses}/share/terminfo/";
        export TERM="xterm";
        export HOME="$TMPDIR";
+
        # disable shutils because it assumes gid 0 exists
        # disable socket because it has two actual network tests that fail
        # disable test_mhlib because it fails for unknown reason
