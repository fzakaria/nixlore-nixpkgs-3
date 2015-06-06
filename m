From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add qt decrypt ssl traffic option
Date: Sat, 06 Jun 2015 16:40:40 +0000
Message-ID: <8201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8201
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this introduces an argument to qt5 that if enabled allows
e.g. wireshark to show decrypted ssl traffic from a qt
application. 
Therefore, a #define has to be uncommented according to https://web.archive.org/web/20131009105758/http://peter.hartmann.tk/blog/2013/04/decrypt-ssl-traffic-of-qt-programs-in-wireshark.html), so qt has to be recompiled.
I used this together with pkgs.replaceDependency to not have to recompile everything which depends on it (i. e. I have something like that in .nixpkgs/config.nix where xyz is the application I want to debug:
packageOverrides = pkgs: rec {
    xzy  = pkgs.replaceDependency { 
        drv = pkgs.xyz;
        oldDependency = pkgs.qt5.base;
        newDependency = pkgs.qt5.base.override { decryptSslTraffic = true; };
    };
})

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8201
base-commit: 142400b8d5f2d05506df38d9212d91ab0eca8fc5
