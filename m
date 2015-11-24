From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "Fixed typo."
Date: Tue, 24 Nov 2015 09:45:04 +0000
Message-ID: <11240.patch.f1f4ea210b65@nixpkgs.nixlore.dev>
In-Reply-To: <11240@nixpkgs.nixlore.dev>
References: <11240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11240/commits/f1f4ea210b650a28c8d5e51ecc9ce43ee862341d
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index c3a32487ecd2..6bb1002a4c67 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -260,10 +260,10 @@ executed and in what order:
       <para>Specifies the phases.  You can change the order in which
       phases are executed, or add new phases, by setting this
       variable.  If it’s not set, the default value is used, which is
-      <literal>prePhases unpackPhase patchPhase preConfigurePhases
-      configurePhase preBuildPhases buildPhase checkPhase
-      preInstallPhases installPhase fixupPhase preDistPhases
-      distPhase postPhases</literal>.
+      <literal>$prePhases unpackPhase patchPhase $preConfigurePhases
+      configurePhase $preBuildPhases buildPhase checkPhase
+      $preInstallPhases installPhase fixupPhase $preDistPhases
+      distPhase $postPhases</literal>.
       </para>
       
       <para>Usually, if you just want to add a few phases, it’s more
