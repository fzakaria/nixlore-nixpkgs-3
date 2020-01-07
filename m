From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=8F=97=EF=B8=8F_=E2=9A=A0=EF=B8=8F_Hydra_database_mai?= =?utf-8?q?ntenance_will_stop_builds_on_2020-01-07.?=
Date: Tue, 07 Jan 2020 22:05:19 +0000
Message-ID: <77152.c571794861@nixpkgs.nixlore.dev>
In-Reply-To: <77152@nixpkgs.nixlore.dev>
References: <77152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77152#issuecomment-571794861
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've confirmed this slowdown is due to creating indexes and a WAL not quite tuned for an import scenario.


```
while true; do printf "\n\n\n\n======> %s\n" "$(date)" >&2; echo "select * from pg_stat_activity where application_name = 'pg_restore';"; sleep 5; done | psql -x postgres
```
