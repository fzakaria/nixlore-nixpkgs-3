From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] docs/rl: Update release log to match the updates to the default attributes
Date: Tue, 17 Mar 2020 17:20:45 +0000
Message-ID: <82794.patch.57b200d48079@nixpkgs.nixlore.dev>
In-Reply-To: <82794@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794/commits/57b200d4807922e221ee075abeedee9d80bb96df
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2009.xml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index 635f18950b7b..ba272653fe16 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -118,13 +118,16 @@
 
        <programlisting>
 environment.systemPackages = [
-(pkgs.phpbase.buildEnv { exts = pp: with pp; [
+(pkgs.php.buildEnv { exts = pp: with pp; [
     imagick
     exts.opcache
     exts.pdo_mysql
   ]; })
 ];</programlisting>
 
+       The default <literal>php</literal> attribute haven't lost any extensions by default though. It
+       has added the <literal>opcache</literal> extension as an additional extension.
+
        All native PHP extensions are available under <package><![CDATA[phpPackages.exts.<name?>]]></package>.
      </para>
      <para>
