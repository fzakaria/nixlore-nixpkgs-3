From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres ensurePermissions not working
Date: Mon, 20 Jan 2020 06:17:49 +0000
Message-ID: <77515.c576123677@nixpkgs.nixlore.dev>
In-Reply-To: <77515@nixpkgs.nixlore.dev>
References: <77515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77515#issuecomment-576123677
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about socket-based authentication for Postgres. I only used user/password authentication. Our authentication configuration looks like the following.
```
    authentication = lib.mkForce ''
      # Generated file; do not edit!
      # TYPE  DATABASE        USER            ADDRESS                 METHOD
      local   all             postgres                                peer map=postgres
      local   all             admins                                  peer map=zhen      
      host    all             all             127.0.0.1/32            md5
      host    all             all             ::1/128                 md5
    '';

    identMap = ''
      # MAPNAME       SYSTEM-USERNAME         PG-USERNAME
      zhen            zhen                    admins
      postgres        postgres                postgres
    '';

```

The user `me` is not among it because it is for an app role and doesn't match a Linux user. 
Are you saying that `ensureUsers` works only for Linux users?
