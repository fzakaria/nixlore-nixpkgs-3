From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.zarith: 1.7 -> 1.8
Date: Mon, 22 Apr 2019 15:06:26 +0000
Message-ID: <58932.c485443775@nixpkgs.nixlore.dev>
In-Reply-To: <58932@nixpkgs.nixlore.dev>
References: <58932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58932#issuecomment-485443775
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Can you explain this change? Why was 564653f91d7031495a0b955c744a578352f34576 effectively reverted by this PR? The justification is laid out in commit: this breaks downstream projects which depend on CAML_LD_LIBRARY_PATH containing `dllzarith.so`, of which [I maintain one](https://github.com/thoughtpolice/rv32-sail/blob/d88292356551e6ae48c772e8af73f5bc982cdf1a/nix/sail.nix#L8), and `buildOcaml` fixes this use case by correctly propagating that in its `setup-hook`

I just tested the following patch after reverting 1c84236 and it seems to work just fine. Nothing else was necessary to update `zarith` to 1.8 while using `buildOcaml`, and my project can now build its `lem` dependency successfully. Can we revert this PR and re-apply my (and the following) change?

```diff
diff --git a/pkgs/development/ocaml-modules/zarith/default.nix b/pkgs/development/ocaml-modules/zarith/default.nix
index d91f6e1c8a3..1d331090a44 100644
--- a/pkgs/development/ocaml-modules/zarith/default.nix
+++ b/pkgs/development/ocaml-modules/zarith/default.nix
@@ -6,9 +6,9 @@
 let source =
   if stdenv.lib.versionAtLeast ocaml.version "4.02"
   then {
-    version = "1.7";
-    url = https://github.com/ocaml/Zarith/archive/release-1.7.tar.gz;
-    sha256 = "0fmblap5nsbqq0dab63d6b7lsxpc3snkgz7jfldi2qa4s1kbnhfn";
+    version = "1.8";
+    url = https://github.com/ocaml/Zarith/archive/release-1.8.tar.gz;
+    sha256 = "1cn63c97aij19nrw5hc1zh1jpnbsdkzq99zyyk649c4s3xi3iqq7";
   } else {
     version = "1.3";
     url = http://forge.ocamlcore.org/frs/download.php/1471/zarith-1.3.tgz;
```
