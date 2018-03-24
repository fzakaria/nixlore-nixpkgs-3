From: "Tom Smeets" <tom@tsmeets.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a derefPath function that copies a path to the store
Date: Sat, 24 Mar 2018 12:05:06 +0000
Message-ID: <37730.patch.e490a5c0e30f@nixpkgs.nixlore.dev>
In-Reply-To: <37730@nixpkgs.nixlore.dev>
References: <37730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37730/commits/e490a5c0e30fb966410bf0729dd824db73f11590
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function will copy a path to the nix store. The difference with
using `src = ./.` is how symbolic links are handled. Nix normally just copies those links as-is into the store.
This function can be used to dereference all symbolic links.

```
{ stdenv, derefPath }:
stdenv.mkDerivation rec {
  name = "hello";

  src = derefPath {
    name = "${name}-src";
    src = ./.;
  };
}
```

This is a quick and dirty fix for the following issues in `NixOS/nix`:
* https://github.com/NixOS/nix/issues/1232
* https://github.com/NixOS/nix/issues/897
---
 pkgs/build-support/deref-path.nix | 3 +++
 pkgs/top-level/all-packages.nix   | 2 ++
 2 files changed, 5 insertions(+)
 create mode 100644 pkgs/build-support/deref-path.nix

diff --git a/pkgs/build-support/deref-path.nix b/pkgs/build-support/deref-path.nix
new file mode 100644
index 000000000000..bf097124909e
--- /dev/null
+++ b/pkgs/build-support/deref-path.nix
@@ -0,0 +1,3 @@
+{ runCommand }:
+{ name, src }:
+runCommand name {} "cp -aL ${toString src}/ $out/"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96d3ecee2c78..99b0db329573 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -113,6 +113,8 @@ with pkgs;
 
   cmark = callPackage ../development/libraries/cmark { };
 
+  derefPath = callPackage ../build-support/deref-path.nix { };
+
   dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
     inherit dhall-nix;
   };
