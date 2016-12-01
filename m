From: "Marius Bergmann" <marius@yeai.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rssh: Make rssh a valid shell
Date: Thu, 01 Dec 2016 13:51:08 +0000
Message-ID: <20834.patch.d2523a4f3db5@nixpkgs.nixlore.dev>
In-Reply-To: <20834@nixpkgs.nixlore.dev>
References: <20834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20834/commits/d2523a4f3db5fa80f835c10188dd59a25be0c2ee
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rssh package did not have the 'shellPath' attribute, so it could not
be used as the default shell for a nixos user. I fixed this by adding
the attribute.
---
 pkgs/shells/rssh/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/rssh/default.nix b/pkgs/shells/rssh/default.nix
index 8aa6c2608fa1..f1fb4d03121d 100644
--- a/pkgs/shells/rssh/default.nix
+++ b/pkgs/shells/rssh/default.nix
@@ -79,4 +79,8 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ arobyn ];
   };
+
+  passthru = {
+    shellPath = "/bin/rssh";
+  };
 }
