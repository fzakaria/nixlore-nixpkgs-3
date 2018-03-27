From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elixir/generic-builder: patch shebang in bin/elixir
Date: Tue, 27 Mar 2018 22:04:11 +0000
Message-ID: <37946.patch.a4b7047f7fd3@nixpkgs.nixlore.dev>
In-Reply-To: <37946@nixpkgs.nixlore.dev>
References: <37946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37946/commits/a4b7047f7fd385bae3555a9fd00b4f248647342a
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain Nix versions used to provide a very feature limited shell as the sandbox
/bin/sh. When built in such an environment elixir build would fail due to usage
of certain glob patterns not supported by the sandbox /bin/sh in bin/elixir.

As such Nix versions may still be out in the wild, including Hydra builders, we
patch bin/elixir to avoid reliance on any particular feature set of the sandbox
/bin/sh.
---
 pkgs/development/interpreters/elixir/generic-builder.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index 78598ce3d81e..a6022cc2d926 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -35,6 +35,10 @@ in
       then "ERL_COMPILER_OPTIONS=debug_info"
       else "";
 
+    preConfigure = ''
+      patchShebangs bin/elixir
+    '';
+
     preBuild = ''
       # The build process uses ./rebar. Link it to the nixpkgs rebar
       rm -v rebar
