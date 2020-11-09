From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: 4.5 -> 4.14
Date: Mon, 09 Nov 2020 03:42:39 +0000
Message-ID: <75609.c723736225@nixpkgs.nixlore.dev>
In-Reply-To: <75609@nixpkgs.nixlore.dev>
References: <75609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75609#issuecomment-723736225
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got to a similar NPE using `nix-review` and trying to run Tuxguitar,
```
cd ~/Projects/nixpkgs
nix run nixpkgs.nixpkgs-review
nixpkgs-review pr 75609
nix-shell -p tuxguitar

[nix-shell:~/.cache/nixpkgs-review/pr-75609]$ tuxguitar
java.lang.NullPointerException
at java.base/java.io.Reader.<init>(Reader.java:167)
at java.base/java.io.InputStreamReader.<init>(InputStreamReader.java:72)
at org.eclipse.swt.graphics.Device.lambda$overrideThemeValues$0(Device.java:719)
at org.eclipse.swt.graphics.Device.overrideThemeValues(Device.java:733)
at org.eclipse.swt.graphics.Device.init(Device.java:693)
at org.eclipse.swt.widgets.Display.init(Display.java:3345)
at org.eclipse.swt.graphics.Device.<init>(Device.java:176)
at org.eclipse.swt.widgets.Display.<init>(Display.java:623)
at org.eclipse.swt.widgets.Display.<init>(Display.java:614)
at org.herac.tuxguitar.ui.swt.SWTApplication.createDisplay(SWTApplication.java:65)
at org.herac.tuxguitar.ui.swt.SWTApplication.<init>(SWTApplication.java:15)
at org.herac.tuxguitar.ui.swt.SWTApplicationFactory.createApplication(SWTApplicationFactory.java:9)
at org.herac.tuxguitar.app.ui.TGApplication.<init>(TGApplication.java:25)
at org.herac.tuxguitar.app.ui.TGApplication$1.createInstance(TGApplication.java:56)
at org.herac.tuxguitar.app.ui.TGApplication$1.createInstance(TGApplication.java:54)
at org.herac.tuxguitar.util.singleton.TGSingletonUtil.getInstance(TGSingletonUtil.java:12)
at org.herac.tuxguitar.app.ui.TGApplication.getInstance(TGApplication.java:54)
at org.herac.tuxguitar.app.synchronizer.TGSynchronizerControllerImpl.<init>(TGSynchronizerControllerImpl.java:18)
at org.herac.tuxguitar.app.TuxGuitar.createUIContext(TuxGuitar.java:116)
at org.herac.tuxguitar.app.TuxGuitar.createApplication(TuxGuitar.java:102)
at org.herac.tuxguitar.app.TGMainSingleton.launchTuxGuitar(TGMainSingleton.java:59)
at org.herac.tuxguitar.app.TGMainSingleton.launchSingleton(TGMainSingleton.java:47)
```
To me tuxguitar is currently broken after an nixpkgs/home-manager update, so I'd rather have it broken with the nullptr, than with a library incompatibility and terminating right away, it feels that this is a step in the right direction anyways and maybe having a `swt4_14` isn't really justified.
