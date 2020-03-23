From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! git: 2.25.1 -> 2.26.0
Date: Mon, 23 Mar 2020 12:58:50 +0000
Message-ID: <83210.patch.8c45770f919f@nixpkgs.nixlore.dev>
In-Reply-To: <83210@nixpkgs.nixlore.dev>
References: <83210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83210/commits/8c45770f919f70c3c8a4df3193e2e7774ab870a3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 47d3e57b8950..61d0f41328eb 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -110,6 +110,7 @@ stdenv.mkDerivation {
     make -C contrib/subtree
   '' + (stdenv.lib.optionalString perlSupport ''
     make -C contrib/diff-highlight
+    make -C contrib/credential/netrc
   '') + (stdenv.lib.optionalString stdenv.isDarwin ''
     make -C contrib/credential/osxkeychain
   '') + (stdenv.lib.optionalString withLibsecret ''
