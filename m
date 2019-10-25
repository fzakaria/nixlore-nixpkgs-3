From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Fri, 25 Oct 2019 10:56:05 +0000
Message-ID: <71967.rc338996356@nixpkgs.nixlore.dev>
In-Reply-To: <71967.patch.94455d04b20b@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev> <71967.patch.94455d04b20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#discussion_r338996356
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1272,8 +1272,17 @@ self: super: {
>    # upstream issue: https://github.com/vmchale/atspkg/issues/12
>    language-ats = dontCheck super.language-ats;
>  
> -  # polysemy has occasional test failures from what looks like buggy async tests.
> -  # We think this will probably be fixed when updating to the polysemy version in LTS-15.
> -  polysemy = dontCheck super.polysemy;
> +  # polysemy-plugin requires polysemy >= 1.2.0.0
> +  polysemy = self.polysemy_1_2_2_0;

The problem with bumping `polysemy` to 1.2.2.0 is that it is from the LTS-14 package set, so bumping may cause any other packages in LTS-14 depending on it to fail to build:

https://github.com/NixOS/nixpkgs/blob/e8a36cdf57193e56514aa6eeff936159372f0ace/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L1609

Instead, what you should do is edit polysemy-plugin to depend on `polysemy_1_2_2_0` instead of `polysemy`:

```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8bea3fc73d7..566aaa9c025 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1276,4 +1276,9 @@ self: super: {
   # We think this will probably be fixed when updating to the polysemy version in LTS-15.
   polysemy = dontCheck super.polysemy;
 
+  # polysemy is locked to version 1.0.0.0 from LTS-14, but polysemy-plugin needs a
+  # later version of polysemy.  This override can probably be dropped when we move
+  # to LTS-15.
+  polysemy-plugin = super.polysemy-plugin.override { polysemy = self.polysemy_1_2_2_0; };
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
```
