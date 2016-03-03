From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cudatoolkit: add version 7.5
Date: Thu, 03 Mar 2016 06:15:30 +0000
Message-ID: <9797.c191598289@nixpkgs.nixlore.dev>
In-Reply-To: <9797@nixpkgs.nixlore.dev>
References: <9797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9797#issuecomment-191598289
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested on master

```
$ ./result/bin/nsight 
CompilerOracle: exclude java/lang/reflect/Array.newInstance
java.lang.NoClassDefFoundError: Could not initialize class sun.util.calendar.ZoneInfoFile
    at sun.util.calendar.ZoneInfo.getTimeZone(ZoneInfo.java:663)
    at java.util.TimeZone.getTimeZone(TimeZone.java:560)
    at java.util.TimeZone.setDefaultZone(TimeZone.java:657)
    at java.util.TimeZone.getDefaultRef(TimeZone.java:624)
    at java.util.Date.normalize(Date.java:1193)
    at java.util.Date.toString(Date.java:1027)
    at org.eclipse.equinox.launcher.Main.log(Main.java:2423)
    at org.eclipse.equinox.launcher.Main.run(Main.java:1476)
    at org.eclipse.equinox.launcher.Main.main(Main.java:1438)
```
