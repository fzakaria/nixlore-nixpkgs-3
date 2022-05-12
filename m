From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Thu, 12 May 2022 21:26:41 +0000
Message-ID: <63489.c1125437102@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-1125437102
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still a problem. baloo was torturing my cpu for hours, and i never need it. should be default off
(or at least disable fancy features like "scan archives")

> I disabled it via `balooctl disable`

also remove data in `~/.local/share/baloo/` with `balooctl purge`

`balooctl disable` works by adding this to `~/.config/baloofilerc`
```ini
[Basic Settings]
Indexing-Enabled=false
```
by default, `Indexing-Enabled=true`, but this is not stored in baloofilerc

solution:
before kde reads the `~/.config/baloofilerc` file ...
if baloofilerc does not exist
get the default config
override the default config with something like `/etc/kde/baloo/baloofilerc`
(there we can set `Indexing-Enabled=false`)
write the config to `~/.config/baloofilerc`

based on [plasma-desktop/kcms/spellchecking/spellcheckingskeleton.cpp](https://github.com/KDE/plasma-desktop/blob/master/kcms/spellchecking/spellcheckingskeleton.cpp)

im not fluent in c++ (maybe someone can finish this patch)
```cc
// plasma-desktop/kcms/baloo/balooconfigskeleton.cpp

#include "balooconfigskeleton.h"
#include <qstring.h>
#include <qstandardpaths.h>
#include <qfile.h>
#include <kconfig.h>

// https://api.kde.org/frameworks/kconfig/html/kcoreconfigskeleton_8cpp_source.html
BalooConfigSkeleton::BalooConfigSkeleton(const QString &configname, QObject *parent)
    : KCoreConfigSkeleton(configname, parent)
{
    qDebug() << "Creating BalooConfigSkeleton from configname = " << configname << " (" << (void *)this << ")";

    // https://code.woboq.org/qt5/kf5/kconfig/src/core/kcoreconfigskeleton.h.html
    // KCoreConfigSkeletonPrivate *const d;

    // TODO get path of user config dir
    //QString file = QStandardPaths::writableLocation(resourceType) + QLatin1Char('/') + configname;
    QString file = QLatin1String('/home/user/.config/') + configname;

    QString fileName = QFileInfo(fileName).canonicalFilePath();
    if (fileName.isEmpty()) { // file doesn't exist (yet)
        // get default config
        // set custom default config: setIndexingEnabled(false)
        // write custom default config
    }

    // https://code.woboq.org/qt5/kf5/kconfig/src/core/ksharedconfig.cpp.html
    d->mConfig = KSharedConfig::openConfig(configname, KConfig::FullConfig);
}
```
why?
we could simply change the default value of `Indexing-Enabled` in
`baloo-5.93.0/src/lib/baloosettings.kcfg`
```xml
<kcfgfile name="baloofilerc" />

  <group name="Basic Settings">
    <entry name="indexingEnabled" key="Indexing-Enabled" type="Bool">
      <label>Indexing-Enabled</label>  
      <default>true</default>
    </entry>
  </group>
```
... but that is too invasive
it's better to keep the internal default value
and instead, init the user's baloofilerc with our custom default value

baloo is provided by `libsForQt5.baloo`

baloo is used in plasma-desktop: https://download.kde.org/stable/plasma/5.24.5/plasma-desktop-5.24.5.tar.xz

`plasma-desktop-5.24.5/kcms/baloo/kcm.cpp`
```cc
    // enable baloo runner if we have indexing enabled, otherwise disable it
    KConfig cfg(QStringLiteral("krunnerrc"));
    KConfigGroup grp = cfg.group("Plugins");
    grp.writeEntry("baloosearchEnabled", balooSettings()->indexingEnabled(), KConfig::Notify);
```
suspicious files in baloo sources ...

https://download.kde.org/stable/frameworks/5.93/baloo-5.93.0.tar.xz

`baloo-5.93.0/src/lib/baloosettings.kcfg`
```xml
<kcfgfile name="baloofilerc" />

  <group name="Basic Settings">
    <entry name="indexingEnabled" key="Indexing-Enabled" type="Bool">
      <label>Indexing-Enabled</label>  
      <default>true</default>
    </entry>
  </group>

    <entry name="onlyBasicIndexing" key="only basic indexing" type="Bool">
      <label>only basic indexing</label>
      <default>false</default>
    </entry>
```
`~/.config/baloofilerc` is saved in

`baloo-5.93.0/src/lib/indexerconfig.cpp`
```cc
    BalooSettings m_settings;
// ...
IndexerConfig::~IndexerConfig()
{
    d->m_settings.save();
    delete d;
}
```
suspicious files in baloo install ...

`baloo-5.93.0/etc/xdg/autostart/baloo_file.desktop`
```ini
[Desktop Entry]
Type=Application
Exec=/nix/store/zrccy43gf5ashh3b2lf9r7i371inrlr1-baloo-5.93.0/libexec/baloo_file
X-KDE-StartupNotify=false
X-KDE-autostart-condition=baloofilerc:Basic Settings:Indexing-Enabled:true
X-KDE-autostart-phase=0
X-GNOME-Autostart-enabled=true
```
`baloo-5.93.0/share/systemd/user/kde-baloo.service`
```ini
[Unit]
Description=Baloo File Indexer Daemon
PartOf=graphical-session.target

[Service]
ExecStart=/nix/store/zrccy43gf5ashh3b2lf9r7i371inrlr1-baloo-5.93.0/libexec/baloo_file
BusName=org.kde.baloo
Slice=background.slice
ExecCondition=/nix/store/zrccy43gf5ashh3b2lf9r7i371inrlr1-baloo-5.93.0/bin/kde-systemd-start-condition --condition "baloofilerc:Basic Settings:Indexing-Enabled:true"

[Install]
WantedBy=graphical-session.target
```
```
nix-shell '<nixpkgs>' -A plasma-desktop
eval ${unpackPhase:-unpackPhase}
cd plasma-desktop-*
eval ${configurePhase:-configurePhase}
eval ${buildPhase:-buildPhase}
```
```
nix-shell '<nixpkgs>' -A libsForQt5.kdeFrameworks.baloo
eval ${unpackPhase:-unpackPhase}
cd baloo-*
eval ${configurePhase:-configurePhase}
eval ${buildPhase:-buildPhase}
```
