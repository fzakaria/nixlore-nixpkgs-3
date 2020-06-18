From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-built packages having issues running on fontconfig 2.13 distros
Date: Thu, 18 Jun 2020 09:33:52 +0000
Message-ID: <82983.c645902532@nixpkgs.nixlore.dev>
In-Reply-To: <82983@nixpkgs.nixlore.dev>
References: <82983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82983#issuecomment-645902532
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same error comes to `pkgs.eclipses.eclipse-java` on Debian Testing (Bullseye).
Unable to use input method Dvorak and Chewing in `fcitx` installed on Debian.
#### Terminal output when running:
```bash
shamrock@debian64-201909:~$ . ~/.nix-profile/etc/profile.d/nix.sh 
shamrock@debian64-201909:~$ eclipse

(process:5145): Gtk-WARNING **: 03:02:56.130: Locale not supported by C library.
	Using the fallback 'C' locale.

(process:5163): Gtk-WARNING **: 03:02:56.618: Locale not supported by C library.
	Using the fallback 'C' locale.
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
org.eclipse.m2e.logback.configuration: The org.eclipse.m2e.logback.configuration bundle was activated before the state location was initialized.  Will retry after the state location is initialized.
org.eclipse.m2e.logback.configuration: Logback config file: /media/shamrock/Thirdspace/shamrock-shared/targets/Projects/ShamrockLee/eclipse-workspace/.metadata/.plugins/org.eclipse.m2e.logback.configuration/logback.1.15.0.20191217-1149.xml
org.eclipse.m2e.logback.configuration: Initializing logback

(Eclipse:5163): Gtk-CRITICAL **: 03:05:41.183: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkScrollbar

(Eclipse:5163): Gtk-CRITICAL **: 03:05:43.405: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkScrollbar
```
`eclipse-java` works well (without these problems) on NixOS.
