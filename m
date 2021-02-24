From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyplot not working in ipython
Date: Wed, 24 Feb 2021 07:27:59 +0000
Message-ID: <80147.c784857897@nixpkgs.nixlore.dev>
In-Reply-To: <80147@nixpkgs.nixlore.dev>
References: <80147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80147#issuecomment-784857897
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a working proposal that could have made it into 20.09, but it has been scrapped in favour of more complex solution (https://github.com/NixOS/nixpkgs/pull/102949), which seems stalled :(.

If you *really* need this to work, try creating a `shell.nix` in which you define the variables set by `makeWrapper`. We are lucky matplotlib backend doesn't require any qml/qt plugin except the base, so this should be enough:
```nix
let
  pkgs = import <nixpkgs> { };

  matplotlib = pkgs.python3Packages.matplotlib.override { enableQt = true; };

in
  pkgs.mkShell {
    buildInputs = [ matplotlib ];

    QT_PLUGIN_PATH = with pkgs.qt5; "${qtbase}/${qtbase.qtPluginPrefix}";

    shellHook = "python -i";
  }
```
