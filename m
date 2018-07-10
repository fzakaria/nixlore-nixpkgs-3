From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib-lxqt fails with error: expected primary-expression before 'const'
Date: Tue, 10 Jul 2018 05:59:08 +0000
Message-ID: <43272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43272
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
building
build flags: -j1 -l1 SHELL=/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash
Scanning dependencies of target lxqt_autogen
[  3%] Automatic MOC and UIC for target lxqt
[  3%] Built target lxqt_autogen
[  7%] Generating singleapplicationadaptor.cpp, singleapplicationadaptor.h
[ 11%] Generating notifications_interface.cpp, notifications_interface.h
[ 15%] Generating notifications_interface.moc
[ 19%] Generating singleapplicationadaptor.moc
Scanning dependencies of target lxqt
[ 23%] Building CXX object CMakeFiles/lxqt.dir/lxqthtmldelegate.cpp.o
[ 26%] Building CXX object CMakeFiles/lxqt.dir/lxqtplugininfo.cpp.o
/tmp/nix-build-liblxqt-0.12.0.drv-0/source/lxqtplugininfo.cpp: In static member function 'static LXQt::PluginInfoList LXQt::PluginInfo::search(const QStringList&, const QString&, const QString&)':
/tmp/nix-build-liblxqt-0.12.0.drv-0/source/lxqtplugininfo.cpp:107:14: error: expected primary-expression before 'const'
     foreach (const QString &desktopFilesDir, desktopFilesDirs)
              ^~~~~
/tmp/nix-build-liblxqt-0.12.0.drv-0/source/lxqtplugininfo.cpp:107:5: error: 'foreach' was not declared in this scope
     foreach (const QString &desktopFilesDir, desktopFilesDirs)
     ^~~~~~~
/tmp/nix-build-liblxqt-0.12.0.drv-0/source/lxqtplugininfo.cpp:107:5: note: suggested alternative: 'fread'
     foreach (const QString &desktopFilesDir, desktopFilesDirs)
     ^~~~~~~
     fread
/tmp/nix-build-liblxqt-0.12.0.drv-0/source/lxqtplugininfo.cpp:102:87: warning: unused parameter 'serviceType' [-Wunused-parameter]
 PluginInfoList PluginInfo::search(const QStringList& desktopFilesDirs, const QString& serviceType, const QString& nameFilter)
                                                                                       ^~~~~~~~~~~
/tmp/nix-build-liblxqt-0.12.0.drv-0/source/lxqtplugininfo.cpp:102:115: warning: unused parameter 'nameFilter' [-Wunused-parameter]
 PluginInfoList PluginInfo::search(const QStringList& desktopFilesDirs, const QString& serviceType, const QString& nameFilter)
                                                                                                                   ^~~~~~~~~~
make[2]: *** [CMakeFiles/lxqt.dir/build.make:98: CMakeFiles/lxqt.dir/lxqtplugininfo.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/lxqt.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/q9gir6wf775j1dkwc7afa6m54n7hd9n2-liblxqt-0.12.0.drv' failed with exit code 2
```

### Steps to reproduce

build liblxqt on nixos-unstable

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
~/dotfiles master*
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.53, NixOS, 18.09pre145524.2a8a5533d18 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre145524.2a8a5533d18"`
 - channels(imalison): `"nixpkgs-18.09pre145527.84d8eeae047"`
 - nixpkgs: `/home/imalison/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43272
