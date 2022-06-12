From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install a new KDE theme
Date: Sun, 12 Jun 2022 22:32:29 +0000
Message-ID: <76615.c1153309722@nixpkgs.nixlore.dev>
In-Reply-To: <76615@nixpkgs.nixlore.dev>
References: <76615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76615#issuecomment-1153309722
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When installing the theme kpackagetool tries to install the dependencies, which are described in the package by links in the form of kns://. To handle such links, the knshandler plugin was created. This plugin is part of the frameworkintegration package.
>
> As far as I understood, the path to search the knshandler is **hard-coded** to the installation location of the kpackage package. As a result, on NixOS the search for knshandler occurs along the following path `<hash>-kpackage-<version>/libexec/kf5/kpackagehandlers/knshandler.`
>
> But rigth path is: `<hash>-frameworkintegration-<version>/libexec/kf5/kpackagehandlers/knshandler`

yes. [this](https://www.pling.com/p/1528959) works:
```sh
kde_version=$(kdeinit5 --version | grep KDE | cut -d' ' -f2)
knshandler=$(ls /nix/store/*-frameworkintegration-$kde_version/libexec/kf5/kpackagehandlers/knshandler | head -n1)
$knshandler kns://colorschemes.knsrc/api.kde-look.org/1528959

installing...
```
also [this](https://www.pling.com/p/1473366) works, the message is just a warning:
```
$knshandler kns://colorschemes.knsrc/api.kde-look.org/1473366

installing...
kf.newstuff.core: Could not determine type of archive file ' "/tmp/MNngcQ-RedDotBlackDarkColor.colors" '
```
the other knshandler seems gone
```sh
find /nix/store/*kpackage* -name knshandler
```
trace trace trace ...
brute force ...
```sh
find /nix/store/ -name knshandler
```
nope

strace!
```
strace -f -v systemsettings 2>&1 | tee trace.txt
```
this is trying to open
`/nix/store/*-kpackage-5.94.0/libexec/kf5/kpackagehandlers/knshandler`
but no such file

metadata of installed themes are in `~/.local/share/knewstuff3/`

handler programs are defined in
`/nix/store/*-plasma-workspace-5.24.5/share/knsrcfiles/`
`~/.local/share/knsrcfiles/`

/nix/store/*-systemsettings-5.24.5-bin/share/knsrcfiles/lookandfeel.knsrc
```
grep -hr Command /nix/store/*-plasma-workspace-5.24.5/share/knsrcfiles/
AdoptionCommand=plasma-apply-cursortheme %f
AdoptionCommand=plasma-apply-lookandfeel --apply %f
AdoptionCommand=plasma-apply-wallpaperimage %f
AdoptionCommand=plasma-apply-wallpaperimage %f
AdoptionCommand=plasma-apply-colorscheme %f
AdoptionCommand=plasma-apply-desktoptheme %f
AdoptionCommand=/nix/store/lrvjmfpl6jds4xbyzpq2yi7d2pnva0ai-plasma-workspace-5.24.5/libexec/plasma-changeicons %d
```
hmm. lets grep for the error message
```
grep "Could not install dependency" -r /nix/store/*kpackage*

grep: /nix/store/0s3jv0a4p7aqqkwnfnpz79qnamhz042q-kpackage-5.84.0/share/locale/sv/LC_MESSAGES/libkpackage5.mo: binary file matches
grep: /nix/store/0s3jv0a4p7aqqkwnfnpz79qnamhz042q-kpackage-5.84.0/share/locale/sr@latin/LC_MESSAGES/libkpackage5.mo: binary file matches
grep: /nix/store/0s3jv0a4p7aqqkwnfnpz79qnamhz042q-kpackage-5.84.0/share/locale/sr@ijekavianlatin/LC_MESSAGES/libkpackage5.mo: binary file matches
...
```
better : )
```
kde_version=$(kdeinit5 --version | grep KDE | cut -d' ' -f2)
ls /nix/store/*-kpackage-$kde_version* -d

/nix/store/mij35ir9d5zgfg1qkg1n4kvr9g3w1kpm-kpackage-5.94.0-bin
/nix/store/y0snsnbq4ixa3wcs6wfalinwlgfm9l88-kpackage-5.94.0
```
so probably, the problem is in
`/nix/store/*-kpackage-5.94.0/lib/libKF5Package.so`

related

> There must be something wrong with the "candidatePath"! Therefore I tried linking /usr/lib/kf5 to /usr/lib/libexec/kf5 and the issue just went away, cheers! ([kde topic 138995](https://forum.kde.org/viewtopic.php?t=138995#p372415))

> We fixed installing look and feel packages, but the error message is still there. It happens for all plugins installed in /usr/lib/qt/plugins/kcms, but doesn't seem to cause any actual issue. ([kde bug 376764](https://bugs.kde.org/show_bug.cgi?id=376764))

should be fixed since [KDE Frameworks 5.91 (kde bug 448237)](https://bugs.kde.org/show_bug.cgi?id=448237)
