From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opengl: set LD_LIBRARY_PATH everywhere
Date: Fri, 30 Aug 2019 20:26:20 +0000
Message-ID: <67791.patch.6934870810b7@nixpkgs.nixlore.dev>
In-Reply-To: <67791@nixpkgs.nixlore.dev>
References: <67791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67791/commits/6934870810b7a70c2c95b713edf1d817b448c4e2
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately there are still a few programs that need this. To avoid
breaking too many things for the 19.09 release, I recommend making
this true. We can disable it again once we feel confident most of
these cases are handled. Relevant issues:

- #67790
- #66544
- https://discourse.nixos.org/t/getting-an-error-has-anything-regarding-opengl-in-nixpkgs/3641

/cc @ambrop72 @disassembler @lheckemann
---
 nixos/modules/hardware/opengl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 57cac56bd8ab..152914a10268 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -122,7 +122,7 @@ in
       setLdLibraryPath = mkOption {
         type = types.bool;
         internal = true;
-        default = false;
+        default = true;
         description = ''
           Whether the <literal>LD_LIBRARY_PATH</literal> environment variable
           should be set to the locations of driver libraries. Drivers which
