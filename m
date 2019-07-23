From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/misc: Improve stateVersion description
Date: Tue, 23 Jul 2019 20:12:57 +0000
Message-ID: <65314.patch.548d4273e419@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314/commits/548d4273e419d30577f75b423c0322b055bc73ba
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 2e4a176f037a..54009f214ac8 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -53,15 +53,16 @@ in
       # lead systems to stop working.
       example = cfg.release;
       description = ''
-        Every once in a while, a new NixOS release may change
-        configuration defaults in a way incompatible with stateful
-        data. For instance, if the default version of PostgreSQL
-        changes, the new version will probably be unable to read your
-        existing databases. To prevent such breakage, you can set the
-        value of this option to the NixOS release with which you want
-        to be compatible. The effect is that NixOS will option
-        defaults corresponding to the specified release (such as using
-        an older version of PostgreSQL).
+        This option exists to prevent breakage for NixOS modules that depend on
+        state which can't be controlled by them. The value of this option
+        represents the <em>initial</em> NixOS version installed, and should
+        therefore <em>not</em> be ever changed unless you make sure to run all
+        necessary migrations yourself. By fixing this value, NixOS modules can
+        know what version your state is in, such that they can make incompatible
+        changes for new installations, without breaking the module for all
+        existing installations. For example this is used in the postgresql
+        module, where a new module version uses a newer postgresql version which
+        can't read the databases of older versions.
       '';
     };
 
