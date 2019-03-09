From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing is outdated
Date: Sat, 09 Mar 2019 21:42:24 +0000
Message-ID: <57170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57170
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Syncthing 1.1.0 is out, but applying this: 

```diff
diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index a2e38577ecd..1bc83170a66 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -3,14 +3,14 @@
 let
   common = { stname, target, postInstall ? "" }:
     buildGoPackage rec {
-      version = "1.0.1";
+      version = "1.1.0";
       name = "${stname}-${version}";
 
       src = fetchFromGitHub {
         owner  = "syncthing";
         repo   = "syncthing";
         rev    = "v${version}";
-        sha256 = "09qrdh6rvphh6sjyzh3jjil1fkrp9jp8mzrbz9ncqhvqra70f6sw";
+        sha256 = "1qmrh3c4p5vxzjqd0zdmvcqffq75gl4qfg0s8qpkgvdc7qrzzi7i";
       };
 
       goPackagePath = "github.com/syncthing/syncthing";

```

results in lots of output like:

```
lib/pmp/pmp.go:15:2: cannot find package "github.com/AudriusButkevicius/go-nat-pmp" in any of:
        /nix/store/m6g3bwrh2g44ayjq9hsgzwlabp1gqzgq-go-1.11.5/share/go/src/github.com/AudriusButkevicius/go-nat-pmp (from $GOROOT)
        /build/go/src/github.com/AudriusButkevicius/go-nat-pmp (from $GOPATH)
lib/protocol/protocol.go:16:2: cannot find package "github.com/bkaradzic/go-lz4" in any of:
        /nix/store/m6g3bwrh2g44ayjq9hsgzwlabp1gqzgq-go-1.11.5/share/go/src/github.com/bkaradzic/go-lz4 (from $GOROOT)
        /build/go/src/github.com/bkaradzic/go-lz4 (from $GOPATH)
```

did something change in the go packaging process?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57170
