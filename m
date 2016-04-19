From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbanish: init at 1.4
Date: Tue, 19 Apr 2016 09:46:34 +0000
Message-ID: <14815.c211829606@nixpkgs.nixlore.dev>
In-Reply-To: <14815@nixpkgs.nixlore.dev>
References: <14815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14815#issuecomment-211829606
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me but the man page doesn't install properly. You would have to change the recipe like this:

``` diff
--- a/pkgs/tools/X11/xbanish/default.nix
+++ b/pkgs/tools/X11/xbanish/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
     makeFlagsArray+=("PREFIX=$out")
   '';

+  preInstall = ''
+    mkdir -p $out/man/man1
+  '';
+
   meta = {
     description = "Hides mouse pointer while not in use";
     longDescription = ''

```
