From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postfix upgrade fails on 15.09
Date: Sat, 29 Aug 2015 11:59:52 +0000
Message-ID: <9521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9521
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a simple config in 14.12:

```
    postfix = {
      enable = true;
      hostname = "mail.domenkozar.com";
      domain = "domenkozar.com";
      destination = [ "mail.domenkozar.com" "localhost" ];
      rootAlias = "domen@dev.si";
      extraConfig = ''
      '';
    };
```

When I upgrade to 15.09:

```
● postfix.service - Postfix mail server
   Loaded: loaded (/nix/store/hv7lfs2yxl7cfyp5bzz8h8110p1clryy-unit-postfix.service/postfix.service)
   Active: failed (Result: exit-code) since Sat 2015-08-29 13:49:50 CEST; 16ms ago
  Process: 14877 ExecStart=/nix/store/lqyagzswhxqvcw7mqz47sixfpdb5n8xa-postfix-pre-start/bin/postfix-pre-start (code=exited, status=1/FAILURE)
 Main PID: 14877 (code=exited, status=1/FAILURE)

Aug 29 13:49:48 guava postfix/postfix-script[15178]: warning: not set-gid or not owner+group+world executable: /nix/store/cc4pm722gzhrpdlw7maw2ak12ygydx46-postfix-2.11.5/sbin/postqueue
Aug 29 13:49:48 guava postfix/postfix-script[15179]: warning: not set-gid or not owner+group+world executable: /nix/store/cc4pm722gzhrpdlw7maw2ak12ygydx46-postfix-2.11.5/sbin/postdrop
Aug 29 13:49:48 guava postfix/postfix-script[15185]: starting the Postfix mail system
Aug 29 13:49:48 guava postfix/master[15187]: fatal: open lock file /var/lib/postfix/master.lock: cannot open file: Permission denied
Aug 29 13:49:49 guava postfix/master[15186]: fatal: daemon initialization failure
Aug 29 13:49:50 guava postfix/postfix-script[15290]: fatal: mail system startup failed
Aug 29 13:49:50 guava systemd[1]: postfix.service: main process exited, code=exited, status=1/FAILURE
Aug 29 13:49:50 guava systemd[1]: Failed to start Postfix mail server.
Aug 29 13:49:50 guava systemd[1]: Unit postfix.service entered failed state.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9521
