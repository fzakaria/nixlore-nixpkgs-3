From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bash: provide a private /etc for Darwin tests
Date: Fri, 01 Jan 2027 19:36:01 +0000
Message-ID: <610257.patch.960ac5be7310@nixpkgs.nixlore.dev>
In-Reply-To: <610257@nixpkgs.nixlore.dev>
References: <610257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610257/commits/960ac5be73103d0bb054864001f39da84a26bbf8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://lists.gnu.org/archive/html/bug-bash/2027-01/msg00002.html
Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/shells/bash/5.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index b8d963d57762..4fbfb43a4eda 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -235,6 +235,13 @@ lib.warnIf (withDocs != null)
             }
           }
 
+          ${lib.optionalString stdenv.buildPlatform.isDarwin ''
+            # Login shells ignore a missing /etc/profile but report sandbox denials.
+            mkdir "$HOME/etc"
+            echo 'root:x:0:0:root:/root:/bin/sh' > "$HOME/etc/passwd"
+            NIX_REDIRECTS+=":/etc=$HOME/etc"
+          ''}
+
           disabled_checks=(
             # Unsets PATH and breaks, not clear
             run-execscript
