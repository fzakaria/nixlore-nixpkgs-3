From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: 4.5 -> 4.14
Date: Wed, 18 Dec 2019 19:43:23 +0000
Message-ID: <75609.c567182212@nixpkgs.nixlore.dev>
In-Reply-To: <75609@nixpkgs.nixlore.dev>
References: <75609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75609#issuecomment-567182212
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, it seems that the main issue was to find the latest version - 4.14 according to [this page](http://download.eclipse.org/eclipse/downloads/) and the default build procedure seems to work for this version just like the old ones. Yet, that swt based program I tried to run with this version installed failed with:
```
I18n Locale: en found ...
Exception in thread "main" java.lang.NullPointerException
        at java.base/java.io.Reader.<init>(Reader.java:167)
        at java.base/java.io.InputStreamReader.<init>(InputStreamReader.java:72)
        at org.eclipse.swt.graphics.Device.lambda$overrideThemeValues$0(Device.java:719)
        at org.eclipse.swt.graphics.Device.overrideThemeValues(Device.java:733)
        at org.eclipse.swt.graphics.Device.init(Device.java:693)
        at org.eclipse.swt.widgets.Display.init(Display.java:3345)
        at org.eclipse.swt.graphics.Device.<init>(Device.java:176)
        at org.eclipse.swt.widgets.Display.<init>(Display.java:623)
        at org.eclipse.swt.widgets.Display.<init>(Display.java:614)
        at cz.natur.cuni.mirai.math.editor.swt.CommonTasks.shell(CommonTasks.java:180)
        at cz.natur.cuni.mirai.math.editor.swt.MiraiMath.<init>(MiraiMath.java:482)
        at cz.natur.cuni.mirai.math.editor.swt.MiraiMath.main(MiraiMath.java:545)
```
Not sure what that means, but most probably, that the latest swt isn't compatible with this program and it's unmaintained so screw it...

Anyway, swt seems to be updated now. @pSub do you know how to test all packages that depend on swt with this update?
