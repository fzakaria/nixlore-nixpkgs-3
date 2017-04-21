From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: login manager (slim, lightdm) does not start the window manager
Date: Fri, 21 Apr 2017 14:16:14 +0000
Message-ID: <25068.c296202595@nixpkgs.nixlore.dev>
In-Reply-To: <25068@nixpkgs.nixlore.dev>
References: <25068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25068#issuecomment-296202595
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#24172 fixes this for me, without creating .xsession.

```
systemd.targets."multi-user".conflicts = [ "getty@tty1.service" ]
```

See this comment
https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-293714795
