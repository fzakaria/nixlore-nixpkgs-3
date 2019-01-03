From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ktouch: init at 18.12.0
Date: Thu, 03 Jan 2019 01:16:26 +0000
Message-ID: <53256.c451033800@nixpkgs.nixlore.dev>
In-Reply-To: <53256@nixpkgs.nixlore.dev>
References: <53256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53256#issuecomment-451033800
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Do you know whether certain measures need to be taken when packaging QML apps like e.g. changing the QML2_IMPORT_PATH?
Currently this app fails at runtime not finding the kqtquickcharts QML module:

```
$ result/bin/ktouch
can't find resource: "schemata/data.xsd"
qCoreApp Application(0x7ffc8c92eac0)
qrc:/qml/main.qml:129:5: Type HomeScreen unavailable
qrc:/qml/homescreen/HomeScreen.qml:162:26: Type ProfileSelector unavailable
qrc:/qml/homescreen/ProfileSelector.qml:92:13: Type ProfileDetailsItem unavailable
qrc:/qml/homescreen/ProfileDetailsItem.qml:23:1: module "org.kde.charts" is not installed
```
