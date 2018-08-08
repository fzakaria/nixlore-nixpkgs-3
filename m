From: "leira" <leira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode package on mac didn't create a .app extension, macOS didn't recognize it as an app
Date: Wed, 08 Aug 2018 23:14:25 +0000
Message-ID: <44774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44774
X-GitHub-Login: leira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed vscode 1.25.1 on macOS using nix-env, it eventually installed into:

/nix/store/nywspd7xg01a2alqma9m9cmywakcfnv7-vscode-1.25.1/lib/vscode

Though the vscode folder has the proper structure of a macOS app, but it doesn't have a .app extension, so it couldn't be launched by macOS with double click, or through spotlight.

Of course I can launch it using code command, but sometimes I need to launch it through macOS.

The fix seems to be as simple as " mkdir -p $out/lib/vscode.app". I'm new to nix, not sure if that's proper way to fix it.

```
    installPhase =
      if stdenv.system == "x86_64-darwin" then ''
        mkdir -p $out/lib/vscode $out/bin
        cp -r ./* $out/lib/vscode
        ln -s $out/lib/vscode/Contents/Resources/app/bin/code $out/bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44774
