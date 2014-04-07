From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] Add comment about using requireFile in nixpkgs
Date: Mon, 07 Apr 2014 14:14:19 +0000
Message-ID: <2160.patch.668ce7588ccd@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160/commits/668ce7588ccd6ede604b83030f5e83988167c96c
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index c08a6c3a265f..cc3a39c4166d 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -83,6 +83,7 @@ rec {
     (stdenv.lib.concatMapStrings (x: "ln -s '${x.path}' '${x.name}';\n") entries));
 
   # Require file
+  # Do not use in derivations as part of nixpkgs
   requireFile = {name, sha256, url ? null, message ? null} :
     assert (message != null) || (url != null);
     let msg =
