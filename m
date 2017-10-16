From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] leksah: jailbreak to remove specific dependency to haskell-gi-overloading_0_0
Date: Mon, 16 Oct 2017 08:25:13 +0000
Message-ID: <30462.patch.5df540bc05cd@nixpkgs.nixlore.dev>
In-Reply-To: <30462@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462/commits/5df540bc05cdee6beb8e26848b9adb80656c6be8
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f2ad4b62052d..ef3682f54b07 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -979,4 +979,7 @@ self: super: {
 
   # tests fail
   leksah-server = dontCheck super.leksah-server;
+
+  # depends on haskell-gi-overloading-0.0
+  leksah = doJailbreak super.leksah;
 }
