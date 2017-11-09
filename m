From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-completion: allow lazy loading where possible
Date: Thu, 09 Nov 2017 17:45:14 +0000
Message-ID: <31445.patch.0384ffe68b6b@nixpkgs.nixlore.dev>
In-Reply-To: <31445@nixpkgs.nixlore.dev>
References: <31445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31445/commits/0384ffe68b6b764791cbed9ec25f5515edb37d6e
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not necessary to source all possible completions found in
NIX_PROFILES.  As the list found in NIX_PROFILES is a subset of
XDG_DATA_DIRS, we can instead rely on bash-completion's lazy
loading facilty[1].

[1]: https://github.com/scop/bash-completion/blob/2.7/bash_completion#L2020-L2022
---
 nixos/modules/programs/bash/bash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index e23849d350b4..161492730d78 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -20,7 +20,7 @@ let
       nullglobStatus=$(shopt -p nullglob)
       shopt -s nullglob
       for p in $NIX_PROFILES; do
-        for m in "$p/etc/bash_completion.d/"* "$p/share/bash-completion/completions/"*; do
+        for m in "$p/etc/bash_completion.d/"*; do
           . $m
         done
       done
