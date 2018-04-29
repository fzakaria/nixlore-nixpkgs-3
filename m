From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS docs: making it easier to hack on
Date: Sun, 29 Apr 2018 23:34:54 +0000
Message-ID: <39649.c385290491@nixpkgs.nixlore.dev>
In-Reply-To: <39649@nixpkgs.nixlore.dev>
References: <39649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39649#issuecomment-385290491
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! `xmlformat` (http://www.kitebird.com/software/xmlformat/, with https://github.com/openSUSE/daps/blob/ac18bdbdafb4a0f4722baa933c8ac40d05e6e205/etc/docbook-xmlformat.conf#L2) works nicely:
```diff
-</para>
-
-<para>For configuring a gateway, optionally with explicitly specified interface:
-
+ </para>
+ <para>
+  For configuring a gateway, optionally with explicitly specified interface:
 <programlisting>
 networking.defaultGateway6 = {
   address = "fe00::1";
   interface = "enp0s3";
 }
 </programlisting>
-</para>
-
-<para>See <xref linkend='sec-ipv4' /> for similar examples and additional information.
-</para>
-
+ </para>
+ <para>
+  See <xref linkend='sec-ipv4' /> for similar examples and additional
+  information.
+ </para>
 </section>

```
