From: "zopa" <zopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd.services scripts: Allow languages besides shell
Date: Fri, 28 Aug 2015 11:59:56 +0000
Message-ID: <9490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9490
X-GitHub-Login: zopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets me write
```
systemd.services.hstest.script = {
  text = ''
    {-# LANGUAGE OverloadedStrings #-}
    import Prelude hiding (FilePath)
    import Turtle

    main = do
      output "/root/turtleout" (fromString . show <$> ls "/var")
      sleep 600
  '';
language = "haskell";
env = pkgs.haskellPackages.ghcWithPackages (p: [ p.turtle ]);
```
  };

Supports only haskell at the moment, but it won't be too hard to add others.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9490
base-commit: 439b56d5f04ce5f655db32ce3fb119ab10e989e6
