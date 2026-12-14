From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibletime: fix qt call is ambiguous build failure Co-authored-by: Felix Stupp <felix.stupp@banananet.work>
Date: Mon, 14 Dec 2026 08:16:43 +0000
Message-ID: <602235.patch.586efd51c62f@nixpkgs.nixlore.dev>
In-Reply-To: <602235@nixpkgs.nixlore.dev>
References: <602235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602235/commits/586efd51c62f681fb3f757106a155f5c1d59a3a9
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibletime/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bi/bibletime/package.nix b/pkgs/by-name/bi/bibletime/package.nix
index 327937c4d8b2..d8498957d17f 100644
--- a/pkgs/by-name/bi/bibletime/package.nix
+++ b/pkgs/by-name/bi/bibletime/package.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "http://github.com/bibletime/bibletime/commit/378c83d1fec533a04976b055cf11f2707384f269.patch";
       hash = "sha256-BPqPZqcJSRdCFf/vkqNjD7QvHgtIAeGdtZ+mQtIn71Y=";
     })
+    (fetchpatch {
+      url = "https://github.com/bibletime/bibletime/commit/237910463609a08b6b5795b74d9217c7acb63d9b.patch";
+      hash = "sha256-TT8Ue3u3LKHiYuKt8cfFDeRSZtOnl7xtv1vScQLh300=";
+    })
   ];
 
   nativeBuildInputs = [
