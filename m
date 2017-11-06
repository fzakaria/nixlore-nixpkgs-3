From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: declarative users & databases
Date: Mon, 06 Nov 2017 13:26:19 +0000
Message-ID: <29387.c342147663@nixpkgs.nixlore.dev>
In-Reply-To: <29387@nixpkgs.nixlore.dev>
References: <29387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29387#issuecomment-342147663
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use MySQL, but I've stumbled on this:

```
... IDENTIFIED WITH ${if mysql == pkgs.mariadb then "unix_socket" else "auth_socket"};"
```

I think it's a bit flaky check. What if I use `mariadb` from nixpkgs-unstable, but rest of the system is nixos-17.09? It will be detected as `mysql`. Perhaps better to check `(builtins.parseDrvName (mysql.name)).name == "mariadb"`
