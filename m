From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journalctl refuses to read user logs
Date: Tue, 19 Jul 2016 17:53:17 +0000
Message-ID: <16954.c233713164@nixpkgs.nixlore.dev>
In-Reply-To: <16954@nixpkgs.nixlore.dev>
References: <16954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16954#issuecomment-233713164
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce it.

With a new, unprivileged user, I get:

```
$ id
uid=1001(testuser) gid=100(users) groups=100(users)
$ journalctl --user-unit foo
Hint: You are currently not seeing messages from other users and the system.
      Users in groups 'adm', 'systemd-journal', 'wheel' can see all messages.
      Pass -q to turn off this notice.
No journal files were opened due to insufficient permissions.
```

And with my normal user, which is member of the systemd-journal group (and wheel, adm), it works just fine. Tested on NixOS 16.03 and master/unstable/16.09pre.
