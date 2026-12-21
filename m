From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] perl: drop the glibc override for cross builds
Date: Mon, 21 Dec 2026 19:35:46 +0000
Message-ID: <605667.patch.c6e17ae78984@nixpkgs.nixlore.dev>
In-Reply-To: <605667@nixpkgs.nixlore.dev>
References: <605667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605667/commits/c6e17ae78984638757257f9ea4ab2e0b90b34127
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221193546.LaqwxB4h6RcC6ntTqBraSnZLNEzawr9yMPCBOEiY7bM@z>

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/interpreters/perl/interpreter.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 2be556cb801f..fbe7a1847b62 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -172,8 +172,6 @@ stdenv.mkDerivation (
             "-Dlibpth=\"\""
             "-Dglibpth=\"\""
             "-Ddefault_inc_excludes_dot"
-            # https://github.com/arsv/perl-cross/issues/158
-            "-Dd_gnulibc=define"
           ]
         else
           (
