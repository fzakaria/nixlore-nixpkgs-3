From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/xserver: drop intel from videoDrivers
Date: Mon, 11 Feb 2019 21:44:06 +0000
Message-ID: <55583.patch.cdc396dd6c0f@nixpkgs.nixlore.dev>
In-Reply-To: <55583@nixpkgs.nixlore.dev>
References: <55583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55583/commits/cdc396dd6c0f1ab59a8ba54179fbc1bf3ca2d013
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 9 +++++++++
 nixos/modules/services/x11/xserver.nix     | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 428f9bef5fbd..1ba91e47acb2 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -515,6 +515,15 @@
      provisioning.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The <literal>intel</literal> driver has been removed from the default list of
+     <link linkend="opt-services.xserver.videoDrivers">X.org video drivers</link>.
+     The <literal>modesetting</literal> driver should take over automatically,
+     it is better maintained upstream and has less problems with advanced features.
+     Some performance regressions on some GPU models might happen.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 34ae8c11a3f0..34fbefa4256b 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -240,7 +240,7 @@ in
       videoDrivers = mkOption {
         type = types.listOf types.str;
         # !!! We'd like "nv" here, but it segfaults the X server.
-        default = [ "ati" "cirrus" "intel" "vesa" "vmware" "modesetting" ];
+        default = [ "ati" "cirrus" "vesa" "vmware" "modesetting" ];
         example = [
           "ati_unfree" "amdgpu" "amdgpu-pro"
           "nv" "nvidia" "nvidiaLegacy340" "nvidiaLegacy304"
