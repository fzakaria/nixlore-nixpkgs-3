From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyloggingpp: init at 9.95.0
Date: Tue, 10 Oct 2017 00:52:19 +0000
Message-ID: <30256.c335328111@nixpkgs.nixlore.dev>
In-Reply-To: <30256@nixpkgs.nixlore.dev>
References: <30256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30256#issuecomment-335328111
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux I also need:

```diff
diff --git a/pkgs/development/libraries/easyloggingpp/default.nix b/pkgs/development/libraries/easyloggingpp/default.nix
index 3bfcd7331c8..9fe8a998548 100644
--- a/pkgs/development/libraries/easyloggingpp/default.nix
+++ b/pkgs/development/libraries/easyloggingpp/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [cmake];
   buildInputs = [gtest];
   cmakeFlags = [ "-Dtest=ON" "-Dbuild_static_lib=ON" ];
-  NIX_CFLAGS_COMPILE = "-std=c++11";
+  NIX_CFLAGS_COMPILE = "-std=c++11 -pthread";
   meta = {
     description = "C++ logging library";
     homepage = https://muflihun.github.io/easyloggingpp/;
```
