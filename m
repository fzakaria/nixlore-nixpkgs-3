From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet crashes on start (plasma5)
Date: Wed, 12 Feb 2020 23:08:29 +0000
Message-ID: <77290.c585464155@nixpkgs.nixlore.dev>
In-Reply-To: <77290@nixpkgs.nixlore.dev>
References: <77290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77290#issuecomment-585464155
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't mind picking this up, however I'm not sure how to do this exactly. Could you give me some pointers @matthewbauer ? (or anyone else ofc)

To be honest, I'm as confused as you are. `coredumpctl info PID` and `coredumpctl debug PID` will give you some more information. It looks like the same thing as https://github.com/NixOS/nixpkgs/issues/68316 where QT_PLUGIN_PATH / QML2_IMPORT_PATH / XDG_DATA_DIRS / XDG_CONFIG_DIRS is set to the wrong value. Perhaps try replacing wrapQtApp with a `export XDG_DATA_DIRS=...` header in https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/kwallet-pam.nix#L11.
