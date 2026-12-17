From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coq.rocqPackages.serapi.src: fix the eval
Date: Thu, 17 Dec 2026 22:20:12 +0000
Message-ID: <603970.patch.ce9808770da7@nixpkgs.nixlore.dev>
In-Reply-To: <603970@nixpkgs.nixlore.dev>
References: <603970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603970/commits/ce9808770da70c374d2f4b973a5a298d08f7dc2b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails irrecoverably as:

```
$ nix build -f. coq.rocqPackages.serapi.src
evaluation warning: 'coq' is deprecated, use 'rocqPackages.coq' instead, or 'rocq-core' if you do not need the Coq compatibility binaries
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/rocq-modules/serapi/default.nix:115:15:
          114|       {
          115|         src = fetchzip {
             |               ^
          116|           url = "https://github.com/ejgallego/coq-serapi/releases/download/${version}/coq-serapi-${

       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:872:11:
          871|         transformDrv (
          872|           constructDrv (
             |           ^
          873|             final:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'broken' missing
```

After the change the error is the usual catchable exception:

```
$ nix build -f. coq.rocqPackages.serapi.src
evaluation warning: 'coq' is deprecated, use 'rocqPackages.coq' instead, or 'rocq-core' if you do not need the Coq compatibility binaries
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/rocq-modules/serapi/default.nix:115:15:
          114|       {
          115|         src = fetchzip {
             |               ^
          116|           url = "https://github.com/ejgallego/coq-serapi/releases/download/${version}/coq-serapi-${

       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:872:11:
          871|         transformDrv (
          872|           constructDrv (
             |           ^
          873|             final:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: unhandled 'broken' version
```
---
 pkgs/development/rocq-modules/serapi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/serapi/default.nix b/pkgs/development/rocq-modules/serapi/default.nix
index 816707ea8f38..61367b0dbabd 100644
--- a/pkgs/development/rocq-modules/serapi/default.nix
+++ b/pkgs/development/rocq-modules/serapi/default.nix
@@ -116,7 +116,7 @@ in
           url = "https://github.com/ejgallego/coq-serapi/releases/download/${version}/coq-serapi-${
             if version == "8.11.0+0.11.1" then version else builtins.replaceStrings [ "+" ] [ "." ] version
           }.tbz";
-          hash = release."${version}".hash;
+          hash = release."${version}".hash or (throw "unhandled '${version}' version");
         };
 
         patches =
