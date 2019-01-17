From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx, postgresql: give corresponding groups permission to read
Date: Thu, 17 Jan 2019 20:36:29 +0000
Message-ID: <46670.c455322922@nixpkgs.nixlore.dev>
In-Reply-To: <46670@nixpkgs.nixlore.dev>
References: <46670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46670#issuecomment-455322922
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've worked around the problem of PG with a hack:
```
      systemd.services.postgresql.script = lib.mkForce ''
         ...
         ${initConfigScript}
         chmod 700 ${cfg.dataDir}
         exec postgres
      '';
      systemd.services.postgresql.postStart = lib.mkAfter ''
          chmod 750 -R ${cfg.dataDir}
      '';
```
They must have fixed this problem in PG11 (https://paquier.xyz/postgresql-2/postgres-11-group-access/)
