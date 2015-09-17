From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jitsi fails to show anything
Date: Thu, 17 Sep 2015 19:07:03 +0000
Message-ID: <3482.c141191431@nixpkgs.nixlore.dev>
In-Reply-To: <3482@nixpkgs.nixlore.dev>
References: <3482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3482#issuecomment-141191431
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon had two errors that I didn't:
```
Fontconfig warning: line 26: empty font directory name
...
14:43:07.560 SEVERE: [38] util.UtilActivator.uncaughtException().108 An uncaught exception occurred in thread=Thread[AWT-EventQueue-0,6,main] and message was: null
java.lang.NullPointerException
    at sun.awt.X11FontManager.getDefaultPlatformFont(X11FontManager.java:779)
    at sun.font.SunFontManager$2.run(SunFontManager.java:433)
    at java.security.AccessController.doPrivileged(Native Method)
    at sun.font.SunFontManager.<init>(SunFontManager.java:376)
    at sun.awt.X11FontManager.<init>(X11FontManager.java:32)
    ...
```
I haven't run Nix outside of NixOS yet, so I can't say whether it's fixed right now, but if it's still present then it's a problem interacting with that environment, and fonts not loading seems like a good reason for a GUI not to appear.  (#9785 fixed the errors I saw except for the system tray ones.)
