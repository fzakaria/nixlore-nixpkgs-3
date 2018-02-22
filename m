From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config.sound: Disable sound by default
Date: Thu, 22 Feb 2018 07:26:39 +0000
Message-ID: <35319.patch.53585c8776c4@nixpkgs.nixlore.dev>
In-Reply-To: <35319@nixpkgs.nixlore.dev>
References: <35319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35319/commits/53585c8776c4d6a89c221142711f4d3534549862
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1803.xml | 8 ++++++++
 nixos/modules/services/audio/alsa.nix      | 3 ++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1803.xml b/nixos/doc/manual/release-notes/rl-1803.xml
index ce58c4dc95b0..b5776df3a136 100644
--- a/nixos/doc/manual/release-notes/rl-1803.xml
+++ b/nixos/doc/manual/release-notes/rl-1803.xml
@@ -373,6 +373,14 @@ following incompatible changes:</para>
       and <literal>stopJob</literal> provide an optional <literal>$user</literal> argument for that purpose.
     </para>
   </listitem>
+  <listitem>
+    <para>
+      Sound is now disabled by default.
+
+      It can be enabled by setting <option>sound.enable</option> to <literal>true</literal>
+      It will be enabled for you if <option>services.xserver.enable</option> is set to <literal>true</literal>
+    </para>
+  </listitem>
 </itemizedlist>
 
 </section>
diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index acf48d3c3d03..96290cdc0a3f 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -21,7 +21,8 @@ in
 
       enable = mkOption {
         type = types.bool;
-        default = true;
+        default = config.services.xserver.enable;
+        defaultText = "config.services.xserver.enable";
         description = ''
           Whether to enable ALSA sound.
         '';
