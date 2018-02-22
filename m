From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] go_1_10: cleanup remove-test-pie.patch
Date: Thu, 22 Feb 2018 11:38:31 +0000
Message-ID: <35330.patch.394981c23677@nixpkgs.nixlore.dev>
In-Reply-To: <35330@nixpkgs.nixlore.dev>
References: <35330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35330/commits/394981c23677807fae1c3116191b1b76ba32047e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/go/remove-test-pie.patch | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/compilers/go/remove-test-pie.patch b/pkgs/development/compilers/go/remove-test-pie.patch
index 90498be18eb7..fb8e116af76f 100644
--- a/pkgs/development/compilers/go/remove-test-pie.patch
+++ b/pkgs/development/compilers/go/remove-test-pie.patch
@@ -22,17 +22,3 @@
  	// sync tests
  	t.tests = append(t.tests, distTest{
  		name:    "sync_cpu",
-@@ -705,11 +690,11 @@
- 			heading: "API check",
- 			fn: func(dt *distTest) error {
- 				if t.compileOnly {
--return nil
-+					return nil
- 					t.addCmd(dt, "src", "go", "build", filepath.Join(goroot, "src/cmd/api/run.go"))
- 					return nil
- 				}
--return nil
-+				return nil
- 				t.addCmd(dt, "src", "go", "run", filepath.Join(goroot, "src/cmd/api/run.go"))
- 				return nil
- 			},
