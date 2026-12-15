From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README: prefer fetchpatch unless git metadata is needed
Date: Tue, 15 Dec 2026 00:55:48 +0000
Message-ID: <602592.patch.68e1884a7206@nixpkgs.nixlore.dev>
In-Reply-To: <602592@nixpkgs.nixlore.dev>
References: <602592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602592/commits/68e1884a72066a73c26ece9adc563b002812e0b8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/README.md | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index d3df20135db7..e3a1d69d34f2 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -623,26 +623,29 @@ For example: _"fix gcc14 build by adding missing include"_.
 
 ### Fetching patches
 
-In the interest of keeping our maintenance burden and the size of Nixpkgs to a minimum, patches already merged upstream or published elsewhere _should_ be retrieved using `fetchpatch2`:
+To keep Nixpkgs small and easy to maintain, use `fetchpatch` for patches already merged upstream or published elsewhere.
 
 ```nix
 {
   patches = [
-    (fetchpatch2 {
+    (fetchpatch {
       name = "make-no-atomics-a-soft-failure.patch";
-      url = "https://github.com/boostorg/math/commit/7d482f6ebc356e6ec455ccb5f51a23971bf6ce5b.patch?full_index=1";
-      hash = "sha256-9Goa0NTUdSOs1Vm+FnkoSFhw0o8ZLNOw6cLUqCVnF5Y=";
+      url = "https://github.com/boostorg/math/commit/7d482f6ebc356e6ec455ccb5f51a23971bf6ce5b.patch";
+      hash = "sha256-aGvUuN7AMyPogXuDBDRCw3y3dw26zkawU0OpMGSuSx8=";
     })
   ];
 }
 ```
 
+Use `fetchpatch2` when a patch needs Git metadata that `fetchpatch` strips.
+For example, a patch may edit a file and also rename it or change its executable bit.
+
 > [!Warning]
-> If the patch file contains short commit hashes, use `fetchpatch` instead of `fetchpatch2` ([tracking issue](https://github.com/NixOS/nixpkgs/issues/257446)).
-> This is the case if the patch contains a line similar to `index 0c97fcc35..f533e464a 100644`.
-> Depending on the patch source it is possible to expand the commit hash, in which case using `fetchpatch2` is acceptable (e.g. GitHub supports appending `?full_index=1` to the URL, as seen above).
+> `fetchpatch2` also preserves lines such as `index 0c97fcc35..f533e464a 100644`.
+> As the repository grows, Git may lengthen these abbreviated object IDs, [changing the patch hash](https://github.com/NixOS/nixpkgs/issues/257446) even for the same commit.
+> When using `fetchpatch2` with GitHub, append `?full_index=1` to the patch URL to request full object IDs.
 
-If a patch is available online but does not cleanly apply, it can be modified in some fixed ways by using additional optional arguments for `fetchpatch2`.
+If a patch does not apply cleanly, both fetchers accept optional arguments to modify it.
 Check [the `fetchpatch` reference](https://nixos.org/manual/nixpkgs/unstable/#fetchpatch) for details.
 
 When adding patches in this manner you should be reasonably sure that the used URL is stable.
