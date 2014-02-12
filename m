From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.postgresql does not work without local authentication
Date: Wed, 12 Feb 2014 16:16:20 +0000
Message-ID: <1735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1735
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you set `services.postgresql.authentication` as follows:

```
      authentication = pkgs.lib.mkForce ''
        host  all all 127.0.0.1/32 trust
        host  all all ::1/128      trust
      '';
```

And then run `nixos-rebuild switch`, the command appears to hang. The journal reports:

```
Feb 12 16:15:37 nixos postgres[5941]: FATAL:  no pg_hba.conf entry for host "[local]", user "root", database "postgres"
Feb 12 16:15:37 nixos postgres[5941]: FATAL:  no pg_hba.conf entry for host "[local]", user "root", database "postgres"
Feb 12 16:15:37 nixos postgres[5941]: FATAL:  no pg_hba.conf entry for host "[local]", user "root", database "postgres"
Feb 12 16:15:37 nixos postgres[5941]: FATAL:  no pg_hba.conf entry for host "[local]", user "root", database "postgres"
Feb 12 16:15:37 nixos postgres[5941]: FATAL:  no pg_hba.conf entry for host "[local]", user "root", database "postgres"
Feb 12 16:15:37 nixos postgres[5941]: FATAL:  no pg_hba.conf entry for host "[local]", user "root", database "postgres"
Feb 12 16:15:37 nixos postgres[5941]: FATAL:  no pg_hba.conf entry for host "[local]", user "root", database "postgres"
Feb 12 16:15:37 nixos postgres[5941]: FATAL:  no pg_hba.conf entry for host "[local]", user "root", database "postgres"
```

This never seems to timeout.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1735
