From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [qt5] chmod: operation not permitted on Darwin
Date: Sat, 20 May 2017 20:23:15 +0000
Message-ID: <25946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25946
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Lots of qt5 submodules on Darwin fail with the same error:

```
chmod: changing permissions of '/nix/store/zmp7bafl20xm82gqx3wdjidmkalhpnc9-qtx11extras-5.8.0/lib/cmake/Qt5/Qt5Config.cmake': Operation not permitted
```

It seems like it should be a straightforward fix but I can't figure out where the chmod is coming from. Here's a list of them:

- qtx11extras
- qtsvg
- qtxmlpatterns
- qttools
- qtsvg
- qtserialport
- qtserialport

full hydra build log: http://hydra.nixos.org/build/52892789/nixlog/1

/cc @ttuegel @periklis @acowley @copumpkin @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25946
