From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Apply suggestions from code review
Date: Thu, 26 Dec 2019 11:55:38 +0000
Message-ID: <76532.patch.50d840f0f8a6@nixpkgs.nixlore.dev>
In-Reply-To: <76532@nixpkgs.nixlore.dev>
References: <76532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76532/commits/50d840f0f8a6eaba58457cdfa48695deb864ee3f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Florian Klink <flokli@flokli.de>
---
 doc/languages-frameworks/go.xml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
index df20739f35e1..b55c40b546b1 100644
--- a/doc/languages-frameworks/go.xml
+++ b/doc/languages-frameworks/go.xml
@@ -71,7 +71,9 @@ pet = buildGoModule rec {
     <varname>modSha256</varname> can also take <varname>null</varname> as an input.
 
     When `null` is used as a value, the derivation won't be a
-    fixed-output derivation but disable the build sandbox instead. Don't use
+    fixed-output derivation but disable the build sandbox instead. This can be useful outside
+    of nixpkgs where re-generating the modSha256 on each mod.sum changes is cumbersome,
+    but will fail to build by Hydra, as builds with a disabled sanboxe are discouraged.
     this in nixpkgs as Hydra won't build those packages.
   </para>
  </section>
