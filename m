From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Tue, 06 Mar 2018 20:20:53 +0000
Message-ID: <36320.c370914734@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-370914734
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have the derivation working now.

But there is an issue yet: if the dependency `qt5.full` is removed, building fails with the message:

```
export LD_PRELOAD=../src/libgsettings-qt.so.1; qmlplugindump -notrelocatable GSettings 1.0 .. > //nix/store/k504jx105a2l0drdc00jhbscsiifsg3r-gsettings-qt-0.1.20170824/lib/qt-5.10/qml/GSettings.1.0/plugins.qmltypes
This application failed to start because it could not find or load the Qt platform plugin "minimal"
in "".
```
@ttuegel Any clues?
