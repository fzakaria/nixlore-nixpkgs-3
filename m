From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: improvements
Date: Mon, 05 Oct 2015 17:28:12 +0000
Message-ID: <10219.c145605559@nixpkgs.nixlore.dev>
In-Reply-To: <10219@nixpkgs.nixlore.dev>
References: <10219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10219#issuecomment-145605559
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested the build at work using nix on top of ubuntu 14.04.

The application runs same as on top of nixos.

Only glitch/impurity it flushed out is the following:

```
building path(s) ‘/nix/store/a9rfxa0hryy9zsa2zdadhgk3i6a30hf2-digikam-sycoca-4.12.0’
kbuildsycoca4 running...
kbuildsycoca4(373)/kdecore (services) KServicePrivate::init: The desktop entry file  "/usr/share/applications/unity-scope-gdrive.desktop"  has Type= "Application"  but no Exec line 

kbuildsycoca4(373) KBuildServiceFactory::createEntry: Invalid Service :  "/usr/share/applications/unity-scope-gdrive.desktop" 
kbuildsycoca4(373)/kdecore (services) KServicePrivate::init: The desktop entry file  "/usr/share/applications/unity-lens-photos.desktop"  has Type= "Application"  but no Exec line 

kbuildsycoca4(373) KBuildServiceFactory::createEntry: Invalid Service :  "/usr/share/applications/unity-lens-photos.desktop" 
kbuildsycoca4(373)/kdecore (services) KServicePrivate::init: The desktop entry file  "/usr/share/applications/evolution-data-server-uoa.desktop"  has Type= "Application"  but no Exec line 

kbuildsycoca4(373) KBuildServiceFactory::createEntry: Invalid Service :  "/usr/share/applications/evolution-data-server-uoa.desktop" 
building path(s) ‘/nix/store/8lx2g1w4g5sm2ka94wzq7jpcq0q7zc0s-digikam-4.12.0’
building path(s) ‘/nix/store/c02ar6kqs9b3yhc51frpa3v4hadcqd21-user-environment’
```

We should definitly patch this `kbuildsycoca4` program  so that it does not search in `/usr/share` unless this directory is part of `KDELIBS`.

**Addenda**: Fixed by  #10266.
