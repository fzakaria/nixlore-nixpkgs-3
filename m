From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: improvements
Date: Wed, 07 Oct 2015 11:33:21 +0000
Message-ID: <10219.c146162453@nixpkgs.nixlore.dev>
In-Reply-To: <10219@nixpkgs.nixlore.dev>
References: <10219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10219#issuecomment-146162453
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing and it is possible to remove the wrapper's `XDG_DATA_DIRS=""` and digikam would run successfully. What I did like with the wrapper's nullification of `XDG_DATA_DIRS` is
that it would guarantee the soft would run the same way in one context or another. It also
removed a free variable when trying to debug what goes wrong with `KDELIBS` env.

The  `XDG_DATA_DIRS=""` from the sycoca build merely guarantee to get the same build in
non pure nix-shell as you get in pure (as `XDG_DATA_DIRS` is not set in pure env).

Specifying only `XDG_DATA_DIRS` in the sycoca build result in the following runtime error:

```
digikam(13183)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "PhononBackend"  not found 
digikam(13183)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "KIPI/Plugin"  not found 
digikam(13183)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "Digikam/ImagePlugin"  not found
```

Specifying only `XDG_DATA_DIRS` in the wrapper and build result in the following runtime error:

```
digikam(14217)/digikam (core): The bundled profile "libkdcraw/profiles/srgb-d65.icm" cannot be found. Check your installation. 
digikam(14217)/digikam (core): The bundled profile "libkdcraw/profiles/srgb-d65.icm" cannot be found. Check your installation. 
digikam(14217)/digikam (core): The bundled profile "libkdcraw/profiles/widegamut.icm" cannot be found. Check your installation. 
digikam(14217)/digikam (core): The bundled profile "libkdcraw/profiles/prophoto.icm" cannot be found. Check your installation. 
digikam(14217)/digikam (core): The bundled profile "libkdcraw/profiles/srgb-d65.icm" cannot be found. Check your installation. 
digikam(14217)/digikam (core): The bundled profile "libkdcraw/profiles/srgb-d65.icm" cannot be found. Check your installation. 
digikam(14217)/digikam (core): The bundled profile "libkdcraw/profiles/srgb-d65.icm" cannot be found. Check your installation. 
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded 
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded 
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded 
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded 
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded 
WARNING: Phonon::createPath: Cannot connect  Phonon::MediaObject ( no objectName ) to  Phonon::AudioOutput ( no objectName ). 
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded 
WARNING: Phonon::createPath: Cannot connect  Phonon::MediaObject ( no objectName ) to  Phonon::VideoWidget ( no objectName ). 
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded 
digikam(14217)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "KIPI/Plugin"  not found 
digikam(14217)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "Digikam/ImagePlugin"  not found 
digikam(14217)/digikam (core) Digikam::DNotificationWrapper: parent is null 
```

Specifying both `XDG_DATA_DIRS` at sycoca build to same location (`/share` for xdg) seem fine.
However, this is redundant information and as such complicates debug.
