From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using namespaces/capabitilites to sandbox apps
Date: Sun, 14 May 2017 16:57:41 +0000
Message-ID: <25775.c301325251@nixpkgs.nixlore.dev>
In-Reply-To: <25775@nixpkgs.nixlore.dev>
References: <25775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25775#issuecomment-301325251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd service units offers ways to limit access to system resources. It implements all commonly available sandbox techniques on Linux.
Take a look at the hardening options chosen for `systemd-journald` and `systemd-timesyncd`:

```
$ systemctl cat systemd-journald systemd-timesyncd
```
