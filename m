From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] munin: refactor package and add nixos service
Date: Thu, 17 Oct 2013 19:17:07 +0000
Message-ID: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal configuration to test:

```
services = {
    munin-node.enable = true;
    munin-cron = {
      enable = true;
      hosts = ''
        [${config.networking.hostName}]
        address localhost
      '';
      extraGlobalConfig = ''
        contact.email.command mail -s "Munin notification for ''${var:host}" domen@dev.si
      '';
    };
};
```

Wait up to 5min and open `/var/www/munin/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1090
base-commit: 81ef604ae037925ae23133df140a2c38026f530a
