From: "Alexander Schmolck" <alexander.schmolck@smarkets.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! fixup! git: add missing deps for filter-branch etc
Date: Fri, 07 Jul 2017 16:52:15 +0000
Message-ID: <27221.patch.10ff8437d7db@nixpkgs.nixlore.dev>
In-Reply-To: <27221@nixpkgs.nixlore.dev>
References: <27221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27221/commits/10ff8437d7dbe9465b86e07415aa40efbff5d529
X-GitHub-Login: aschmolck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index d7735df66a56..981b57b44c1a 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation {
 
       # Fix references to the perl, sed, awk and various coreutil binaries used by
       # shell scripts that git calls (e.g. filter-branch)
-      read -r -d ''' SCRIPT <<'EOS'
+      SCRIPT="$(cat <<'EOS'
         BEGIN{
           @a=(
             '${perl}/bin/perl', '${gnugrep}/bin/grep', '${gnused}/bin/sed', '${gawk}/bin/awk',
@@ -120,6 +120,7 @@ stdenv.mkDerivation {
           s|(?<=[^#][^/.-])\b''${n}(?=\s)|''${c}|g
         }
       EOS
+      )"
       perl -0777 -i -pe "$SCRIPT" \
         $out/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,stash,submodule,subtree,web--browse}
 
