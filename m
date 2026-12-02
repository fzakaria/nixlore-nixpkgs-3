From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factplusplus: fix naming conflict with C++ concepts
Date: Wed, 02 Dec 2026 18:40:07 +0000
Message-ID: <596750.patch.105ae063e6ad@nixpkgs.nixlore.dev>
In-Reply-To: <596750@nixpkgs.nixlore.dev>
References: <596750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596750/commits/105ae063e6ad8e8f9d4b6042a8b5fb1e7d33ba33
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factplusplus/fix-concepts.patch | 15 +++++++++++++++
 pkgs/by-name/fa/factplusplus/package.nix        |  4 ++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/fa/factplusplus/fix-concepts.patch

diff --git a/pkgs/by-name/fa/factplusplus/fix-concepts.patch b/pkgs/by-name/fa/factplusplus/fix-concepts.patch
new file mode 100644
index 000000000000..14eacf05c64e
--- /dev/null
+++ b/pkgs/by-name/fa/factplusplus/fix-concepts.patch
@@ -0,0 +1,15 @@
+diff --git a/Kernel/tOntologyPrinterLISP.h b/Kernel/tOntologyPrinterLISP.h2
+index 6a113b1..d71dc3b 100644
+--- a/Kernel/tOntologyPrinterLISP.h
++++ b/Kernel/tOntologyPrinterLISP.h2
+@@ -68,8 +68,8 @@ public:		// visitor interface
+ 			return;
+ 		const TDLExpression* decl = axiom.getDeclaration();
+ 		// print only declarations for non-constant entities, ignore datatypes
+-		if (const TDLConceptName* concept = dynamic_cast<const TDLConceptName*>(decl))
+-			o << "(defprimconcept " << concept->getName() << ")\n";
++		if (const TDLConceptName* concept_name = dynamic_cast<const TDLConceptName*>(decl))
++			o << "(defprimconcept " << concept_name->getName() << ")\n";
+ 		else if (const TDLIndividualName* individual = dynamic_cast<const TDLIndividualName*>(decl))
+ 			o << "(defindividual " << individual->getName() << ")\n";
+ 		else if (const TDLObjectRoleName* objectRole = dynamic_cast<const TDLObjectRoleName*>(decl))
diff --git a/pkgs/by-name/fa/factplusplus/package.nix b/pkgs/by-name/fa/factplusplus/package.nix
index 93a118680489..3db185140205 100644
--- a/pkgs/by-name/fa/factplusplus/package.nix
+++ b/pkgs/by-name/fa/factplusplus/package.nix
@@ -16,6 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wzK1QJsNN0Q73NM+vjaE/vLuGf8J1Zu5ZPAkZNiKnME=";
   };
 
+  patches = [
+    ./fix-concepts.patch
+  ];
+
   buildInputs = [ jdk ];
 
   configurePhase = ''
