From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue fails to start "Failed to load configuration file 'etc/geoclue/geoclue.conf'"
Date: Wed, 19 Dec 2018 18:17:58 +0000
Message-ID: <52512.c448694074@nixpkgs.nixlore.dev>
In-Reply-To: <52512@nixpkgs.nixlore.dev>
References: <52512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52512#issuecomment-448694074
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* I was able to fix this for geoclue2: https://github.com/dtzWill/nixpkgs/blob/eb3bc7f363dc56c6da4fa32769fb49554ac19cad/pkgs/development/libraries/geoclue/default.nix

I can't find how to get github to produce the diff I want easily, so here's the changes:

```diff
$ git diff origin/master --no-ext-diff -- pkgs/development/libraries/geoclue                              12:16:04 on 18-12-19
diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
index f2eeb9ae40b..c45c00ce146 100644
--- a/pkgs/development/libraries/geoclue/default.nix
+++ b/pkgs/development/libraries/geoclue/default.nix
@@ -35,7 +35,10 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dsystemd-system-unit-dir=${placeholder "out"}/etc/systemd/system"
+    "-Dintrospection=true"
+    "-Dgtk-doc=true"
     "-Ddemo-agent=${if withDemoAgent then "true" else "false"}"
+    "-Dsysconfdir=${placeholder "out"}/etc"
   ] ++ optionals stdenv.isDarwin [
     "-D3g-source=false"
     "-Dcdma-source=false"
```

But I presently have it disabled and testing it is blocked on big rebuild :).

Might be worth a try if it's a quick test, otherwise maybe I was just trying to fix it and failed and that's why no PR ;).
