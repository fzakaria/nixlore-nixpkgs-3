From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Sat, 10 Aug 2019 07:16:17 +0000
Message-ID: <65247.c520125882@nixpkgs.nixlore.dev>
In-Reply-To: <65247@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#issuecomment-520125882
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a [simple AWT application](https://github.com/taku0/JavaSample) results in `NullPointerException`:
```
Caused by: java.lang.NullPointerException
        at java.desktop/sun.awt.FontConfiguration.getVersion(Unknown Source)
        at java.desktop/sun.awt.FontConfiguration.readFontConfigFile(Unknown Source)
        at java.desktop/sun.awt.FontConfiguration.init(Unknown Source)
        at java.desktop/sun.awt.X11FontManager.createFontConfiguration(Unknown Source)
        at java.desktop/sun.font.SunFontManager$2.run(Unknown Source)
        at java.base/java.security.AccessController.doPrivileged(Native Method)
        at java.desktop/sun.font.SunFontManager.<init>(Unknown Source)
        at java.desktop/sun.awt.FcFontManager.<init>(Unknown Source)
        at java.desktop/sun.awt.X11FontManager.<init>(Unknown Source)
        ... 73 more
```
May or may not related to https://github.com/AdoptOpenJDK/openjdk-build/issues/693.

Reverting `autoPatchelf` to manual `patchelf` and adding `fontconfig` to the `buildInput` fixes this (I don't know why).
https://gist.github.com/taku0/74fe5aba9e9230b363dc8a19fc7c07f1
