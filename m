From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flask-session: fix build with flit_core 4.2.0
Date: Sat, 26 Dec 2026 18:00:45 +0000
Message-ID: <607713.patch.a88ebefa440a@nixpkgs.nixlore.dev>
In-Reply-To: <607713@nixpkgs.nixlore.dev>
References: <607713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607713/commits/a88ebefa440af8e6f7e1c930de6a7257c60b76f2
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-session/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/flask-session/default.nix b/pkgs/development/python-modules/flask-session/default.nix
index c2e7fcd81481..f6865a09aba9 100644
--- a/pkgs/development/python-modules/flask-session/default.nix
+++ b/pkgs/development/python-modules/flask-session/default.nix
@@ -35,6 +35,11 @@ buildPythonPackage rec {
     hash = "sha256-QLtsM0MFgZbuLJPLc5/mUwyYc3bYxildNKNxOF8Z/3Y=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core<4' 'flit_core'
+  '';
+
   build-system = [ flit-core ];
 
   dependencies = [
