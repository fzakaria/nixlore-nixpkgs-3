From: "Paul Kinsky" <pkinsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add tips for resolving https issues in containers
Date: Thu, 26 Jan 2017 23:15:50 +0000
Message-ID: <22183.patch.705b8db57438@nixpkgs.nixlore.dev>
In-Reply-To: <22183@nixpkgs.nixlore.dev>
References: <22183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22183/commits/705b8db574382bababffddd797a005d84cdaf1c2
X-GitHub-Login: inanna-malick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into some issues making HTTPS requests from a container built with buildImage. I've added notes with tips for resolving similar issues.
---
 doc/functions.xml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/functions.xml b/doc/functions.xml
index 6374c15ddf2b..b679aea34bc8 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -523,6 +523,17 @@
   It is possible to inspect the arguments with which an image was built
   using its <varname>buildArgs</varname> attribute.
   </para>
+	
+	
+  <para>
+  If you see errors similar to <literal>getProtocolByName: does not exist (no such protocol name: tcp)</literal>
+  you may need to add <literal>pkgs.iana_etc</literal> to <varname>contents</varname>.
+  </para>
+	
+  <para>
+  If you see errors similar to <literal>Error_Protocol ("certificate has unknown CA",True,UnknownCa)</literal>
+  you may need to add <literal>pkgs.cacert</literal> to <varname>contents</varname>.
+  </para>
 
 </section>
 
