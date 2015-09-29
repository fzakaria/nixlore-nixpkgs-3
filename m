From: "Christian Gram Kalhauge" <christian@kalhauge.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable haddock from hnn
Date: Tue, 29 Sep 2015 05:02:12 +0000
Message-ID: <10128.patch.a43f2113e683@nixpkgs.nixlore.dev>
In-Reply-To: <10128@nixpkgs.nixlore.dev>
References: <10128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10128/commits/a43f2113e68359530c5fc1fdc595c83be9adf3ab
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling haddock in hnn, because the inline '-- ^' is broken, this
breaks the build. By ignoring the haddock build, `hnn` builds again.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d91f8153e20c..d96da945d1e9 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -89389,6 +89389,7 @@ self: {
        pname = "hnn";
        version = "0.2.0.0";
        sha256 = "5cea3b1ab4be9df69328ad31c77fbf3daf0be39c0c92e17e15709ea582ce228e";
+       doHaddock = false;
        libraryHaskellDepends = [
          base binary bytestring hmatrix mwc-random random vector
          vector-binary-instances zlib
