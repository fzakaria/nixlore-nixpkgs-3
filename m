From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-session: Backport querying lock command in xflock4
Date: Tue, 19 Dec 2017 21:22:51 +0000
Message-ID: <30211.c352890364@nixpkgs.nixlore.dev>
In-Reply-To: <30211@nixpkgs.nixlore.dev>
References: <30211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30211#issuecomment-352890364
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilt system with this patch, tested via:

```
xfconf-query -c xfce4-session -p /general/LockCommand -s true -t string --create
xflock4
```

As expected, lock screen didn't show up.
