From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 27 May 2020 22:18:17 +0000
Message-ID: <73795.c634973341@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634973341
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed it on `gedit`

```ShellSession
[jan@localhost ~]$ /nix/store/jcdvq7qgizfn403b3wa8m7i19j2gcx6j-gedit-3.36.2/bin/gedit 

(gedit:3327): Gtk-WARNING **: 00:12:37.163: Locale not supported by C library.
    Using the fallback 'C' locale.
```

compared to

```ShellSession
[jan@localhost ~]$ /nix/store/l2n8w3rzvyra37gpynrzy659h5aqvayl-gedit-3.36.2/bin/gedit 

(gedit:3160): Gtk-WARNING **: 23:53:37.191: Locale not supported by C library.
    Using the fallback 'C' locale.
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
```

But in both cases the program just runs, regardless of the error. Seems like the issue was misattributed.



Now the only problematic workflow will be running programs compiled against fontconfig 2.12 on NixOS with 2.13, since that will not have 2.12 config dir and will fall back to the legacy fontconfig files. Maybe we should remove them altogether, or add an empty `fonts.conf` to prevent the fallthrough.
