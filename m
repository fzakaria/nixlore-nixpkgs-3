From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] clang_9: wiggle the purity.patch so it applies
Date: Thu, 19 Sep 2019 18:44:16 +0000
Message-ID: <69115.patch.f52b3afc8d91@nixpkgs.nixlore.dev>
In-Reply-To: <69115@nixpkgs.nixlore.dev>
References: <69115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69115/commits/f52b3afc8d9132327d44b56b46b11b212b370d29
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/9/clang/purity.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/9/clang/purity.patch b/pkgs/development/compilers/llvm/9/clang/purity.patch
index b30d0d0b5d5b..a6729a9b004e 100644
--- a/pkgs/development/compilers/llvm/9/clang/purity.patch
+++ b/pkgs/development/compilers/llvm/9/clang/purity.patch
@@ -12,11 +12,11 @@ index fe3c0191bb..c6a482bece 100644
 --- a/lib/Driver/ToolChains/Gnu.cpp
 +++ b/lib/Driver/ToolChains/Gnu.cpp
 @@ -494,13 +494,6 @@ void tools::gnutools::Linker::ConstructJob(Compilation &C, const JobAction &JA,
-   if (!Args.hasArg(options::OPT_static)) {
+   if (!IsStatic) {
      if (Args.hasArg(options::OPT_rdynamic))
        CmdArgs.push_back("-export-dynamic");
 -
--    if (!Args.hasArg(options::OPT_shared)) {
+-    if (!Args.hasArg(options::OPT_shared) && !IsStaticPIE) {
 -      const std::string Loader =
 -          D.DyldPrefix + ToolChain.getDynamicLinker(Args);
 -      CmdArgs.push_back("-dynamic-linker");
