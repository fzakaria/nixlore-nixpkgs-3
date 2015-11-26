From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde4 kile: editor component missing and crashes
Date: Thu, 26 Nov 2015 10:54:32 +0000
Message-ID: <11277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11277
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like Kile is broken.

```
nix-shell -p kde4.kile --run kile
```

results in

```
No editor component found. Please check your KDE installation.
```

At this point you can continue by pressing OK, and Kile starts up. Unfortunately, as soon as I try to load a file (a Kile project) it crashes.

```
freddy@fr-laptop:~/Code$ nix-shell -p kde4.kile --run kile
Cannot register object at /kile/MainWindow_1/actions because actions exports its own child objects
kile(5150)/kio (KDirModel) KDirModelPrivate::_k_slotDeleteItems: No node found for item that was just removed: KUrl("file:///home/freddy/fdtd.c") 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-excel.sheet.binary.macroEnabled.12" 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-excel.addin.macroEnabled.12" 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-powerpoint.slideshow.macroEnabled.12" 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-excel.sheet.macroEnabled.12" 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-powerpoint.presentation.macroEnabled.12" 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-word.template.macroEnabled.12" 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-excel.template.macroEnabled.12" 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-powerpoint.template.macroEnabled.12" 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-word.document.macroEnabled.12" 
kile(5150) KMimeTypeRepository::parents: "/nix/store/zc2aw1s7lvv1qw2rx16nf9xjymd67d1w-system-path/share/mime/subclasses"  refers to unknown mimetype  "application/vnd.ms-powerpoint.slide.macroEnabled.12" 
KCrash: Application 'kile' crashing...
KCrash: Attempting to start /run/current-system/sw/lib/kde4/libexec/drkonqi from kdeinit
KCrash: Connect sock_file=/home/freddy/.kde/socket-fr-laptop/kdeinit4__0
QSocketNotifier: Invalid socket 12 and type 'Read', disabling...
```

The above occurs while running `nixos-unstable`, and also when running of master.

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11277
