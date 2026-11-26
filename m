From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmbootstrap: install envkernel.sh into $out/bin
Date: Thu, 26 Nov 2026 18:50:14 +0000
Message-ID: <593765.patch.6f41397fec0b@nixpkgs.nixlore.dev>
In-Reply-To: <593765@nixpkgs.nixlore.dev>
References: <593765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593765/commits/6f41397fec0b5bbdec0b4b193fbc0253d8e02eb0
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmbootstrap/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 7fde48cfd774..1460b8133e70 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -46,6 +46,13 @@ python3Packages.buildPythonApplication rec {
     versionCheckHook
   ];
 
+  # envkernel.sh can be used to locally compile a kernel for Nura, which is
+  # helpful for quick iteration and testing during kernel development.
+  # Docs: https://wiki.nura.eco/wiki/Compiling_kernels_with_envkernel.sh
+  postInstall = ''
+    install -Dm755 helpers/envkernel.sh "$out/bin/pmb-envkernel.sh"
+  '';
+
   # Add test dependency in PATH
   preCheck = ''
     export PYTHONPATH=$PYTHONPATH:${pmb_test}
