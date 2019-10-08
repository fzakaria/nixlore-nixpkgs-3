From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] qtbase: Produce a more helpful mkDerivation error message
Date: Tue, 08 Oct 2019 01:09:00 +0000
Message-ID: <70691.patch.16a0b054acf9@nixpkgs.nixlore.dev>
In-Reply-To: <70691@nixpkgs.nixlore.dev>
References: <70691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70691/commits/16a0b054acf94426c613a9f48f1e8a2b53502d41
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 284a99830b85..3afdd9d4639f 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -1,9 +1,12 @@
 if [ -z "$_qt_mkDerivation" ]
 then
     cat >&2 <<EOF
-Did not detect supported mkDerivation. Build aborted!
+Did not detect supported 'mkDerivation'. Build aborted!
 
-Please refer to the Nixpkgs manual section 'Support for specific programming languages and frameworks/Qt'.
+Please refer to the Nixpkgs manual for help with Qt packaging:
+https://nixos.org/nixpkgs/manual/#sec-language-qt
+
+In particular, see the notes about 'mkDerivation' and 'mkDerivationWith'.
 EOF
     exit 1
 fi
