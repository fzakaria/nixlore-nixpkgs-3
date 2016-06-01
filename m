From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Manual: Explicitly mark commands that require to be run as root
Date: Wed, 01 Jun 2016 18:23:49 +0000
Message-ID: <15589.c223081598@nixpkgs.nixlore.dev>
In-Reply-To: <15589@nixpkgs.nixlore.dev>
References: <15589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15589#issuecomment-223081598
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the following fix it?
``` diff
diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index 42b2cf7..cd18b55 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -26,9 +26,9 @@
     xlink:href="https://github.com/NixOS/nixpkgs/issues">NixOS’ GitHub
     issue tracker</link>.</para>

-    <note>Commands prefixed with <literal>#</literal> have to be run as
+    <para><note>Commands prefixed with <literal>#</literal> have to be run as
     root, either requiring to login as root user or temporarily switching
-    to it using <literal>sudo</literal> for example.</note>
+    to it using <literal>sudo</literal> for example.</note></para>
   </preface>

   <xi:include href="installation/installation.xml" />
```
