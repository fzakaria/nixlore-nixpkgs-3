From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mesa: 19.2.1 -> 19.2.3 (and associated fixes)
Date: Thu, 07 Nov 2019 21:28:13 +0000
Message-ID: <72999.c551272611@nixpkgs.nixlore.dev>
In-Reply-To: <72999@nixpkgs.nixlore.dev>
References: <72999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72999#issuecomment-551272611
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still failing:
> * appeditor

It actually fails on master
```
../src/DesktopApp.vala:133.28-133.32: error: Invalid assignment from owned expression to unowned variable
            unowned string _path = info.get_string (KeyFileDesktop.KEY_PATH);
                           ^^^^^
../src/DesktopApp.vala:134.17-134.21: error: The name `_path' does not exist in the context of `AppEditor.DesktopApp.get_path'
            if (_path == null) {
                ^^^^^
../src/DesktopApp.vala:135.17-135.21: error: The name `_path' does not exist in the context of `AppEditor.DesktopApp.get_path'
                _path = "";
                ^^^^^
../src/DesktopApp.vala:138.20-138.24: error: The name `_path' does not exist in the context of `AppEditor.DesktopApp.get_path'
            path = _path;
                   ^^^^^
```

I can fix this since I maintain it :+1:
