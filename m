From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkice: 1.6 -> 1.8
Date: Fri, 01 Jan 2027 22:42:08 +0000
Message-ID: <608835.c8292727806@nixpkgs.nixlore.dev>
In-Reply-To: <608835@nixpkgs.nixlore.dev>
References: <608835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608835#issuecomment-8292727806
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd enable the upstream test suite plus a versionCheck to ensure the software still works (and hopefully PRs go through faster):

```diff
diff --git a/pkgs/by-name/da/darkice/package.nix b/pkgs/by-name/da/darkice/package.nix
index d9b1afc5f0ae..9fb06fd837eb 100644
--- a/pkgs/by-name/da/darkice/package.nix
+++ b/pkgs/by-name/da/darkice/package.nix
@@ -13,6 +13,7 @@
   libvorbis,
   libsamplerate,
   autoreconfHook,
+  versionCheckHook,
 }:

 stdenv.mkDerivation (finalAttrs: {
@@ -53,10 +54,16 @@ stdenv.mkDerivation (finalAttrs: {

   enableParallelBuilding = true;

+  doCheck = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     homepage = "http://darkice.org/";
     description = "Live audio streamer";
     license = lib.licenses.gpl3;
+    mainProgram = "darkice";
     maintainers = with lib.maintainers; [
       ikervagyok
       l33tname
```

the updater "should" work automatically but i think it failed here because the upstream package dropped "trunk" from the build path
