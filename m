From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: switch to 12
Date: Wed, 22 Apr 2020 11:54:41 +0000
Message-ID: <85764.c617731874@nixpkgs.nixlore.dev>
In-Reply-To: <85764@nixpkgs.nixlore.dev>
References: <85764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85764#issuecomment-617731874
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC there is no need to use different node-packages-vXX.nix for each node version. could you please give the following a try?
```diff
--- c/pkgs/development/node-packages/generate.sh
+++ i/pkgs/development/node-packages/generate.sh
@@ -6,6 +6,4 @@ node2nix=$(nix-build ../../.. --no-out-link -A nodePackages.node2nix)
 
 cd ${DIR}
 rm -f ./node-env.nix
-for version in 10 12 13; do
-  "${node2nix}/bin/node2nix" --nodejs-$version -i node-packages-v$version.json -o node-packages-v$version.nix -c composition-v$version.nix
-done
+"${node2nix}/bin/node2nix" -i node-packages.json -o node-packages.nix -c composition.nix
```
so we could use:
```nix
nodePackages_12_x = dontRecurseIntoAttrs (callPackage ../development/node-packages {
  nodejs = pkgs.nodejs-12_x;
});
```
