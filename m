From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keybase fails to start
Date: Wed, 30 Oct 2019 20:09:49 +0000
Message-ID: <72324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72324
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ keybase chat read
▶ INFO Starting keybase.service.
▶ ERROR dial unix /run/user/499/keybase/keybased.sock: connect: no such file or directory
```

```
  systemd.user.services.keybase.unitConfig.ConditionUser = lib.mkForce null;
```

fixes it

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72324
