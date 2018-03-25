From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various cleanups of meson projects
Date: Sun, 25 Mar 2018 06:17:58 +0000
Message-ID: <37613.c375948362@nixpkgs.nixlore.dev>
In-Reply-To: <37613@nixpkgs.nixlore.dev>
References: <37613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37613#issuecomment-375948362
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Night Light stopped working.

Looks like the same problem as last time: `/etc/dbus-1/system.conf` expects some files to be in `${colord}/etc/dbus-1/system.d`, which in reality is in `${colord}/share/system.d`.

Instead of patching colord I tried a more general solution, adding `share/dbus-1/system.d` as a dbus include dir:
```diff
modified   pkgs/development/libraries/dbus/make-system-conf.xsl
@@ -27,6 +27,7 @@
       <xsl:for-each select="str:tokenize($serviceDirectories)">
         <servicedir><xsl:value-of select="." />/share/dbus-1/system-services</servicedir>
         <includedir><xsl:value-of select="." />/etc/dbus-1/system.d</includedir>
+        <includedir><xsl:value-of select="." />/share/dbus-1/system.d</includedir>
       </xsl:for-each>
     </busconfig>
   </xsl:template>
```
This worked, and looking at the [dbus manual](https://dbus.freedesktop.org/doc/dbus-daemon.1.html) seems correct:
> This is intended to allow extension of the system bus by particular packages. For example, if CUPS wants to be able to send out notification of printer queue changes, it could install a file to **/usr/share/dbus-1/system.d** or **/etc/dbus-1/system.d** that allowed all apps to receive this message and allowed the printer daemon user to send it.

Not sure if it's the best solution though, as it seems very uncommon to put these conf files in `share/...`.
