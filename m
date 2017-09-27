From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] qt5, plasma-5: Make 'bin' output the first one
Date: Wed, 27 Sep 2017 01:02:43 +0000
Message-ID: <29827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29827
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stay consistent with other multiple output packages.

This was discussed previously at https://github.com/NixOS/nixpkgs/pull/28470#issuecomment-324688600 and AFAICT this simply does work. Full `nox-review` is still running overnight but `nixos/release.nix  -A tests.plasma5.x86_64-linux` passed.

According to 
````
git grep -E '(breeze-qt5|frameworkintegration|kapidox|baloo|bluez-qt|frameworkintegration|kactivities|kapidox|kcmutils|kconfig|kcoreaddons|kdbusaddons|kdeclarative|kdesignerplugin|kemoticons|kfilemetadata|kglobalaccel|khtml|ki18n|kiconthemes|kidletime|kinit|kio|kjobwidgets|kjsembed|kjs|kmediaplayer|knewstuff|knotifications|kpackage|kparts|kpeople|kross|krunner|kservice|ktexteditor|ktextwidgets|kwallet|kwayland|kxmlgui|plasma-framework|solid|sonnet|syntax-highlighting|kinit|kwin|libplist|baloo|kactivities|kcmutils|kdeclarative|kdesignerplugin|kemoticons|kfilemetadata|kglobalaccel|khotkeys|khtml|kiconthemes|kio|kjobwidgets|kjsembed|kjs|kmediaplayer|knewstuff|knotifications|kpackage|kparts|kpeople|kross|krunner|kservice|ktexteditor|ktextwidgets|kwallet|kxmlgui|libksysguard|plasma-framework|baloo|bluez-qt|kactivities|kcmutils|kconfig|kcoreaddons|kdbusaddons|kdeclarative|kdesignerplugin|kemoticons|kfilemetadata|kglobalaccel|khotkeys|khtml|ki18n|kiconthemes|kidletime|kio|kjobwidgets|kjsembed|kjs|kmediaplayer|knewstuff|knotifications|kpackage|kparts|kpeople|kross|krunner|kservice|ktexteditor|ktextwidgets|kwallet|kwayland|kxmlgui|libksysguard|plasma-framework|solid|sonnet|syntax-highlighting|baloo|bluez-qt|kactivities|kcmutils|kconfig|kcoreaddons|kdbusaddons|kdeclarative|kdesignerplugin|kemoticons|kfilemetadata|kglobalaccel|khotkeys|khtml|ki18n|kiconthemes|kidletime|kio|kjobwidgets|kjsembed|kjs|kmediaplayer|knewstuff|knotifications|kpackage|kparts|kpeople|kross|krunner|kservice|ktexteditor|ktextwidgets|kwallet|kwayland|kxmlgui|libksysguard|plasma-framework|solid|sonnet|syntax-highlighting|oxygen|breeze-qt5|khotkeys|kwin|libksysguard|oxygen|plasma-workspace|systemsettings|plasma-workspace|caffe|libplist|caffe|qtbase|qtcharts|qtconnectivity|qtdeclarative|qtlocation|qtmultimedia|qtquickcontrols2|qtsensors|qtsvg|qttools|qtwayland|qtwebchannel|qtwebengine|qtwebsockets|qtbase|qtcharts|qtconnectivity|qtdeclarative|qtlocation|qtmultimedia|qtquickcontrols2|qtsensors|qtsvg|qttools|qtwayland|qtwebchannel|qtwebengine|qtwebsockets|systemsettings)}'
````

all package references should be fixed as well (all using `getLib` and such).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29827
base-commit: 9b7bf9cd912541c1fac78eb5f27d6e853ac6808c
