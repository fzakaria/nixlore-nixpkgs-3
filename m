From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/cygwin: fix Git HTTPS support in bootstrap tools
Date: Tue, 22 Dec 2026 04:00:57 +0000
Message-ID: <605845.patch.34556138e22f@nixpkgs.nixlore.dev>
In-Reply-To: <605845@nixpkgs.nixlore.dev>
References: <605845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605845/commits/34556138e22f11677d7596790797b8312357a81f
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/stdenv/cygwin/make-bootstrap-tools.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/cygwin/make-bootstrap-tools.nix b/pkgs/stdenv/cygwin/make-bootstrap-tools.nix
index 2252288d1f23..048aed697bbf 100644
--- a/pkgs/stdenv/cygwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/cygwin/make-bootstrap-tools.nix
@@ -61,7 +61,9 @@ let
         cp -rd ${gcc-unwrapped}/libexec/* $out/libexec/
         cp -frd ${gcc-unwrapped.lib}/bin/* $out/bin/
         cp -rd ${gcc-unwrapped.lib}/lib/* $out/lib/
-        cp -d "${gitMinimal}"/bin/* "$out"/bin/
+        cp -d "${gitMinimal}"/bin/*.{exe,dll} "$out"/bin/
+        # Git's original exec path is stripped by nuke-refs.
+        cp -d "${gitMinimal}"/libexec/git-core/git-remote-http{,s}.exe "$out"/bin/
         cp -d "${gnugrep}"/bin/* "$out"/bin/
         cp -d "${gnumake}"/bin/* "$out"/bin/
         cp -d "${gnused}"/bin/* "$out"/bin/
