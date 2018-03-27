From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang/generic-builder: patch shebang in Install.src
Date: Tue, 27 Mar 2018 22:04:10 +0000
Message-ID: <37946.patch.f281e0bf15ac@nixpkgs.nixlore.dev>
In-Reply-To: <37946@nixpkgs.nixlore.dev>
References: <37946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37946/commits/f281e0bf15ac9be138ead94cf01590679e394945
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain Nix versions used to provide a very feature limited shell as the sandbox
/bin/sh. When built in such an environment erlang build would succeed however
the resulting package would lack few .boot files. This would result in build
failures of erlang projects when built with such a package.

The boot files are supposed to be included in the erlang package by being
installed with the Install script, however the usage of certain glob patterns
not supported by the sandbox /bin/sh and not aborting on errors would cause them
to be missing.

As such Nix versions may still be out in the wild, including Hydra builders, we
patch the source of the Install script to use stdenv's shell rather than relying
on any particular feature set of the sandbox /bin/sh.

For an example build of erlang where the issue can be seen visit
https://hydra.nixos.org/build/70845721/log -> CTRL-F "cp: cannot stat".

See also:

- https://github.com/NixOS/nixpkgs/issues/36853
- https://github.com/NixOS/nixpkgs/issues/36823
- https://github.com/NixOS/nixpkgs/issues/37638
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 6ea3ac73a4b1..1ae7650de4c0 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -66,6 +66,8 @@ in stdenv.mkDerivation ({
 
   postPatch = ''
     patchShebangs make
+    substituteInPlace erts/etc/unix/Install.src  \
+      --replace "#!/bin/sh" "#!${stdenv.shell}"
 
     ${postPatch}
   '';
