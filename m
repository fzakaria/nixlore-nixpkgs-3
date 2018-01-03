From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mendeley: fix seccomp-bpf crash ("harmless"?), fix gconf errors
Date: Wed, 03 Jan 2018 20:30:10 +0000
Message-ID: <33396.patch.10655c11dfc7@nixpkgs.nixlore.dev>
In-Reply-To: <33396@nixpkgs.nixlore.dev>
References: <33396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33396/commits/10655c11dfc7ec166ce864d8dbdbc2a3ca1c023e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seccomp-bpf crash doesn't seem to negatively impact application (?)
but the error is ugly and can't imagine everything is "fine"
so workaround is to disable the sandbox.

Related:
* hipchat in Arch: https://aur.archlinux.org/packages/hipchat/
* hipchat in ubuntu: https://jira.atlassian.com/browse/HCPUB-3575
* Qt: https://bugreports.qt.io/browse/QTBUG-57709

gconf fix is based on same done w/guake in #16670.
See also:
https://github.com/NixOS/nixpkgs/issues/24709#issuecomment-292565654
---
 pkgs/applications/office/mendeley/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
index b78eaa9fd3f3..19ab0cf1081d 100644
--- a/pkgs/applications/office/mendeley/default.nix
+++ b/pkgs/applications/office/mendeley/default.nix
@@ -96,6 +96,8 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ dpkg which ] ++ deps;
 
+  propagatedUserEnvPkgs = [ gconf ];
+
   unpackPhase = "true";
 
   installPhase = ''
@@ -110,6 +112,7 @@ stdenv.mkDerivation {
 
     wrapProgram $out/bin/mendeleydesktop \
       --add-flags "--unix-distro-build" \
+      --set QTWEBENGINE_DISABLE_SANDBOX 1 \
       ${stdenv.lib.optionalString autorunLinkHandler # ignore errors installing the link handler
       ''--run "$out/bin/install-mendeley-link-handler.sh $out/bin/mendeleydesktop ||:"''}
 
