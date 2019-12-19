From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.6.1 -> 0.7.0
Date: Thu, 19 Dec 2019 14:24:43 +0000
Message-ID: <75932.r334664353@nixpkgs.nixlore.dev>
In-Reply-To: <75932@nixpkgs.nixlore.dev>
References: <75932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75932#pullrequestreview-334664353
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should change to stable features, othewise it shows the command debug trace. 
Would you mind changing it?
```diff
diff --git i/pkgs/shells/nushell/default.nix w/pkgs/shells/nushell/default.nix
index 3e3080aff8c..46dc1db2405 100644
--- i/pkgs/shells/nushell/default.nix
+++ w/pkgs/shells/nushell/default.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
     ++ stdenv.lib.optionals (withAllFeatures && stdenv.isLinux) [ xorg.libX11 ]
     ++ stdenv.lib.optionals (withAllFeatures && stdenv.isDarwin) [ AppKit ];
 
-  cargoBuildFlags = stdenv.lib.optional withAllFeatures "--all-features";
+  cargoBuildFlags = stdenv.lib.optional withAllFeatures "--features=stable";
 
   preCheck = ''
     export HOME=$TMPDIR
```
and rename `withAllFeatures` with `withStableFeatures`
