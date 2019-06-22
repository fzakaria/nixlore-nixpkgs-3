From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rust: document $releaseDir and cargo behaviour
Date: Sat, 22 Jun 2019 19:13:53 +0000
Message-ID: <63666.patch.b03156395c30@nixpkgs.nixlore.dev>
In-Reply-To: <63666@nixpkgs.nixlore.dev>
References: <63666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63666/commits/b03156395c30a2cdcbcab411f60e5f656207bc7d
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 2d9338f2e89b..cfa6670973ec 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -64,6 +64,14 @@ When the `Cargo.lock`, provided by upstream, is not in sync with the
 added in `cargoPatches` will also be prepended to the patches in `patches` at
 build-time.
 
+Any binaries and libraries built will be copied into `$out/lib` and `$out/bin`
+as part of the provided `installPhase`, and Rust packages will also run
+`cargo test` as part of their `checkPhase` by default. Customizations to the
+derivation can find Cargo's build outputs in `$releaseDir` and should not rely
+on assumptions regarding the location of any other target directory in order to
+remain compatible with cross builds.
+
+
 ## Compiling Rust crates using Nix instead of Cargo
 
 ### Simple operation
