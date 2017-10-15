From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: writeShellScriptBin "Is a directory"
Date: Sun, 15 Oct 2017 15:54:32 +0000
Message-ID: <30440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30440
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that trivial-builders' `writeShellScriptBin` is not used anywhere in `nixpkgs` and is currently broken

By invoking it like this:

    pkgs.writeShellScriptBin "locale" ''
      echo en_US.UTF-8
    '';

I get an error like:

    building path(s) ‘/nix/store/891wcaj0vwy2ipv34g1kv7clzy9xriwk-locale’
    /nix/store/891wcaj0vwy2ipv34g1kv7clzy9xriwk-locale: /nix/store/891wcaj0vwy2ipv34g1kv7clzy9xriwk-locale: Is a directory
    builder for ‘/nix/store/77mpib3p732hncqdg74051al5b3gxqwi-locale.drv’ failed with exit code 126


I suspect that the following patch might be enough to fix the problem (but I'm a bit in a hurry, and I haven't properly looked into it)

```diff
diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 14553c33e0..32214db658 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -68,7 +68,7 @@ rec {
         ${text}
         '';
       checkPhase = ''
-        ${stdenv.shell} -n $out
+        ${stdenv.shell} -n $out/bin/${name}
       '';
     };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30440
