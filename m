From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] pythonPackages/neuron-full: remove
Date: Tue, 24 Nov 2026 19:50:31 +0000
Message-ID: <592689.patch.6f52fd8775cb@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/6f52fd8775cb8c43fafd5b8ce8996dd92d60551a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails evaluation on instantiation. It's only used inside
`neuronpy`, so inline it there.
---
 pkgs/top-level/python-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5001b8069b8e..bceaf294c0ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12376,9 +12376,7 @@ self: super: with self; {
 
   neurokit2 = callPackage ../development/python-modules/neurokit2 { };
 
-  neuron-full = pkgs.neuron-full.override { python3 = python; };
-
-  neuronpy = toPythonModule neuron-full;
+  neuronpy = toPythonModule (pkgs.neuron-full.override { python3 = python; });
 
   nevow = callPackage ../development/python-modules/nevow { };
 
