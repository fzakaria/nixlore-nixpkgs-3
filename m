From: "asildnes" <andsild@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slock: added documentation to nixpkgs manual
Date: Thu, 23 Feb 2017 16:05:24 +0000
Message-ID: <23112.patch.2bf3e86e5854@nixpkgs.nixlore.dev>
In-Reply-To: <23112@nixpkgs.nixlore.dev>
References: <23112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23112/commits/2bf3e86e58547ff7da21e181cd18abcd57b52ed8
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/package-notes.xml | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/doc/package-notes.xml b/doc/package-notes.xml
index 0f148f5c898a..44c795537f03 100644
--- a/doc/package-notes.xml
+++ b/doc/package-notes.xml
@@ -382,6 +382,23 @@ it. Place the resulting <filename>package.nix</filename> file into
 
 </section>
 
+<section xml:id="sec-slock">
+
+<title>Slock</title>
+
+<para>
+    Slock requires root for accessing passwords and protecting itself from OOM killing (see also <link xlink:href="https://github.com/NixOS/nixpkgs/issues/9656">this issue</link> for more information). To fix this error, add slock to your system packages and change its uid by modifying your global configuration.nix like so
+    <programlisting>environment.systemPackages = with pkgs; [ slock ];
+security.wrappers = {
+    slock = {
+        source = "${pkgs.slock.out}/bin/slock";
+    };
+};
+    </programlisting>
+</para>
+
+</section>
+
 <section xml:id="sec-steam">
 
 <title>Steam</title>
