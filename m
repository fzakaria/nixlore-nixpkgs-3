From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QML2_IMPORT_PATH is not set by package qtquickcontrols2
Date: Thu, 07 Sep 2017 11:08:00 +0000
Message-ID: <28336.c327768321@nixpkgs.nixlore.dev>
In-Reply-To: <28336@nixpkgs.nixlore.dev>
References: <28336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28336#issuecomment-327768321
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've written a better script for setting `QML2_IMPORT_PATH`. In `nix-shell`, the environment variable `CMAKE_PREFIX_PATH` can serve as input.

```bash
#!/usr/bin/env bash

# Source this file to set QML2_IMPORT_PATH
# We use information from CMAKE_PREFIX_PATH

# read the setting for nullglob ('on' or 'off')
nullglob=$(shopt nullglob | cut -f 2)
# turn on nullglob
if [ $nullglob = "off" ]; then
    shopt -s nullglob
fi

QML2_IMPORT_PATH=
for v in $(echo "$CMAKE_PREFIX_PATH" | tr : '\n' | sort | uniq); do
    list=($v/lib/*/qml)
    for f in "${list[@]}"; do
        if [ -z "$QML2_IMPORT_PATH" ]; then
            QML2_IMPORT_PATH=$f
        else
            QML2_IMPORT_PATH=$QML2_IMPORT_PATH:$f
        fi
    done
done
export QML2_IMPORT_PATH

# turn nullglob back to the initial value
if [ $nullglob = "off" ]; then
    shopt -u nullglob
fi
```
