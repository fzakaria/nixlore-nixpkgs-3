From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/manual: clarify declarative packages section
Date: Thu, 14 Mar 2019 01:47:46 +0000
Message-ID: <57617.patch.f67eb111acf6@nixpkgs.nixlore.dev>
In-Reply-To: <57617@nixpkgs.nixlore.dev>
References: <57617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57617/commits/f67eb111acf66cc3ad0e3da0b57b115e668f6e2b
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/configuration/declarative-packages.xml   | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/configuration/declarative-packages.xml b/nixos/doc/manual/configuration/declarative-packages.xml
index be9884fe9dce..bf7430244545 100644
--- a/nixos/doc/manual/configuration/declarative-packages.xml
+++ b/nixos/doc/manual/configuration/declarative-packages.xml
@@ -14,9 +14,10 @@
 <programlisting>
 <xref linkend="opt-environment.systemPackages"/> = [ pkgs.thunderbird ];
 </programlisting>
-  The effect of this specification is that the Thunderbird package from Nixpkgs
-  will be built or downloaded as part of the system when you run
-  <command>nixos-rebuild switch</command>.
+  The <literal>pkgs</literal> variable is used to reference packages in your
+  root channel. The effect of this specification is that the Thunderbird
+  package from your root Nixpkgs channel will be built or downloaded as part of
+  the system when you run <command>nixos-rebuild switch</command>.
  </para>
 
  <para>
@@ -27,8 +28,10 @@ nixos.firefox   firefox-23.0   Mozilla Firefox - the browser, reloaded
 <replaceable>...</replaceable>
 </screen>
   The first column in the output is the <emphasis>attribute name</emphasis>,
-  such as <literal>nixos.thunderbird</literal>. (The <literal>nixos</literal>
-  prefix allows distinguishing between different channels that you might have.)
+  such as <literal>nixos.thunderbird</literal>. The <literal>nixos</literal>
+  prefix tells us that we want to get the package from the `nixos` channel.
+  Some systems have other channels installed, such as `nixpkgs` or custom
+  channels for development purposes.
  </para>
 
  <para>
