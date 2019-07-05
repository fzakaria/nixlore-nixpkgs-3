From: "dR3b" <dR3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana - Migration failed err: pq: relation \"UQE_user_login\" already exists"
Date: Fri, 05 Jul 2019 11:34:34 +0000
Message-ID: <64281.c508730031@nixpkgs.nixlore.dev>
In-Reply-To: <64281@nixpkgs.nixlore.dev>
References: <64281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64281#issuecomment-508730031
X-GitHub-Login: dR3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed that the group field under "/var/lib/grafana" are not set correctly. Shouldn't "root:root" be used?

```
$ ll /var/lib
drwx------  9 gitea   nogroup 4096  5. Jul 12:04 gitea
drwx------  5 grafana nogroup 4096  5. Jul 09:07 grafana
```

This is not true for "gitea" either?
