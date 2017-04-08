From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Sat, 08 Apr 2017 06:48:06 +0000
Message-ID: <24563.c292699416@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-292699416
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this in the logs (journalctl --user -r):
```
xsession[3257]: powerdevil: KDE Power Management System init failed!
xsession[3257]: powerdevil: "The plugin '/nix/store/sy061mgy5bdr1938r6bylcxcyrrh1ysx-powerdevil-5.9.4/lib/qt5/plugins/kf5/powerdevil/powerdevilupowerbackend.so' uses incompatible Qt library. (5.8.0) [release]"
```

Tried to temporarily move .config then login and have it generate a new one for me, and it worked. It seems one of the configuration files is causing it, restored the folder.

```
cat ~/.config/ksmserverrc
[General]
screenCount=1

[LegacySession: saved at previous logout]
count=0

[Session: saved at previous logout]
clientId1=10d9d4dd64000149003121000000013800006
clientId2=10d9d4dd64000149163288500000027620001
clientId3=10d9d4dd64000149003121000000013800008
count=3
discardCommand1[$e]=rm,$HOME/.config/session/kwin_10d9d4dd64000149003121000000013800006_1491632900_73266
program1=kwin_x11
program2=/nix/store/d0mcw5i4gi68v5hbf59yxs67ygyd28hz-kdeconnect-1.0.3/lib/libexec/kdeconnectd
program3=/nix/store/dj9gwhvb0nnbi8zyhbl2r84i5d7m66la-powerdevil-5.8.6/lib/libexec/org_kde_powerdevil
restartCommand1=kwin_x11,-session,10d9d4dd64000149003121000000013800006_1491632900_73266
restartCommand2=/nix/store/d0mcw5i4gi68v5hbf59yxs67ygyd28hz-kdeconnect-1.0.3/lib/libexec/kdeconnectd,-session,10d9d4dd64000149163288500000027620001_1491632900_57327
restartCommand3=/nix/store/dj9gwhvb0nnbi8zyhbl2r84i5d7m66la-powerdevil-5.8.6/lib/libexec/org_kde_powerdevil,-session,10d9d4dd64000149003121000000013800008_1491632900_57375
restartStyleHint1=0
restartStyleHint2=0
restartStyleHint3=0
userId1=yochai
userId2=yochai
userId3=yochai
wasWm1=true
wasWm2=false
wasWm3=false
```

There are nix store paths in this file! running
`grep /nix/store ~/.config/*`
it's not the only one.

I've removed ~/.config/ksmserverrc and power management seems to be working again. But the nix-store paths that are saved in the configuration files will cause problems again.
