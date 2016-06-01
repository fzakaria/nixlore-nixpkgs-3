From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Manual: Explicitly mark commands that require to be run as root
Date: Wed, 01 Jun 2016 18:20:06 +0000
Message-ID: <15589.c223080559@nixpkgs.nixlore.dev>
In-Reply-To: <15589@nixpkgs.nixlore.dev>
References: <15589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15589#issuecomment-223080559
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok Could it be that the note in the beginning is the problem?
``` diff
@@ -26,6 +26,9 @@
     xlink:href="https://github.com/NixOS/nixpkgs/issues">NixOS’ GitHub
     issue tracker</link>.</para>

+    <note>Commands prefixed with <literal>#</literal> have to be run as
+    root, either requiring to login as root user or temporarily switching
+    to it using <literal>sudo</literal> for example.</note>
   </preface>

   <xi:include href="installation/installation.xml" />
```
Does it have to be wrapped in `<para>` tags? Sorry, I'm not too familiar with docbook...
