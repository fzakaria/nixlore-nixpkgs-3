From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipscan: 3.6.2 -> 3.7.0
Date: Wed, 18 Mar 2020 17:23:07 +0000
Message-ID: <82829.c600761066@nixpkgs.nixlore.dev>
In-Reply-To: <82829@nixpkgs.nixlore.dev>
References: <82829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82829#issuecomment-600761066
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to build, but fails on running with:
```
java.lang.UnsatisfiedLinkError: org.eclipse.swt.internal.gtk.OS._cachejvmptr()V
	at org.eclipse.swt.internal.gtk.OS._cachejvmptr(Native Method)
	at org.eclipse.swt.internal.gtk.OS.cachejvmptr(OS.java:492)
	at org.eclipse.swt.internal.gtk.OS.<clinit>(OS.java:91)
	at org.eclipse.swt.internal.Converter.wcsToMbcs(Converter.java:209)
	at org.eclipse.swt.internal.Converter.wcsToMbcs(Converter.java:155)
	at org.eclipse.swt.widgets.Display.<clinit>(Display.java:161)
	at net.azib.ipscan.gui.GUI.<init>(GUI.java:31)
	at net.azib.ipscan.Main.main(Main.java:45)
```
Investigating.
