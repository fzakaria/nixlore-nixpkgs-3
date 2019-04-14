From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/less: document newly introduced assertion errors in release notes
Date: Sun, 14 Apr 2019 20:19:50 +0000
Message-ID: <59517.patch.5bda94cef6c5@nixpkgs.nixlore.dev>
In-Reply-To: <59517@nixpkgs.nixlore.dev>
References: <59517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59517/commits/5bda94cef6c55332cf5de093543720b470a22839
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1909.xml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 3bdfc5c17631..af304c9b3dd8 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -117,6 +117,17 @@
       The same applies to ModemManager where modem-manager.service is now called ModemManager.service again.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     If <xref linkend="opt-programs.less.configFile" /> is not <literal>null</literal>, and at
+     least one of <xref linkend="opt-programs.less.commands" />,
+     <xref linkend="opt-programs.less.clearDefaultCommands" />,
+     <xref linkend="opt-programs.less.lineEditingKeys" /> or
+     <xref linkend="opt-programs.less.envVariables" />
+     is set, an assertion error will be thrown. Previously
+     <xref linkend="opt-programs.less.configFile" /> took silently precedence over the four options.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
