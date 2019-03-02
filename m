From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Sat, 02 Mar 2019 22:35:18 +0000
Message-ID: <56720.c468967065@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-468967065
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse as I read docs, alter role won't remove permission unless you do ask it. For example, if you change `LOGIN` to `NOLOGIN`, then LOGIN permission will be removed. But this exactly what is asked, no?

Also, note that `roleAttributes` is my addition, which is absent in mysql options. We can drop it, as interested parties can set adhoc:
```
systemd.services.postgres.postStart = lib.mkAfter ''
  $PSQL -c "ALTER ROLE redmine WITH NOLOGIN"
'';
```
Code will be simplified a bit.
