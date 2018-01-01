From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ts3client is missing a library?
Date: Mon, 01 Jan 2018 16:08:25 +0000
Message-ID: <33274.c354661110@nixpkgs.nixlore.dev>
In-Reply-To: <33274@nixpkgs.nixlore.dev>
References: <33274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33274#issuecomment-354661110
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, seems that my previous hypothesis is wrong:
```
 % QT_DEBUG_PLUGINS=1 ts3client
QCoreApplication::applicationDirPath: Please instantiate the QApplication object first
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/ql93xakdkxr4yf65pxbdir2bzy9rq1hg-kitty-0.5.0/lib/qt-5.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/p0ljc7gk9l0phd13war9l4wd458bv2gx-imagemagick-6.9.9-26/lib/qt-5.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/21jkxacqk7raayg9w932qsjbdmlc4h56-xsel-unstable-2016-09-02/lib/qt-5.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/lib/qt-5.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/eeva/lib/qt-5.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/.nix-profile/lib/qt-5.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/xcl0243lnpix1sdg0adbf69x963akrmp-teamspeak-client-3.1.6/lib/teamspeak/platforms/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/xcl0243lnpix1sdg0adbf69x963akrmp-teamspeak-client-3.1.6/lib/teamspeak/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/xcl0243lnpix1sdg0adbf69x963akrmp-teamspeak-client-3.1.6/lib/teamspeak/platforms/libqxcb.so"
Found metadata in lib /nix/store/xcl0243lnpix1sdg0adbf69x963akrmp-teamspeak-client-3.1.6/lib/teamspeak/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 329217
}


Got keys from plugin meta data ("xcb")
loaded library "/nix/store/xcl0243lnpix1sdg0adbf69x963akrmp-teamspeak-client-3.1.6/lib/teamspeak/platforms/libqxcb.so"
QLibraryPrivate::loadPlugin failed on "/nix/store/xcl0243lnpix1sdg0adbf69x963akrmp-teamspeak-client-3.1.6/lib/teamspeak/platforms/libqxcb.so" : "Cannot load library /nix/store/xcl0243lnpix1sdg0adbf69x963akrmp-teamspeak-client-3.1.6/lib/teamspeak/platforms/libqxcb.so: "
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: xcb.

Reinstalling the application may fix this problem.
[1]    13921 abort      QT_DEBUG_PLUGINS=1 ts3client
