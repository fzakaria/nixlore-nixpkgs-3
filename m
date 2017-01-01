From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arbtt service: init
Date: Sun, 01 Jan 2017 17:58:57 +0000
Message-ID: <21570.c269912681@nixpkgs.nixlore.dev>
In-Reply-To: <21570@nixpkgs.nixlore.dev>
References: <21570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21570#issuecomment-269912681
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one thing I couldn't work out how to do is to have the service only be enabled for some users. Currently if arbtt.enable = true, then the service runs for all users, which seems potentially undesirable.

Maybe it is a program that doesn't make a lot of sense as a system-wide service?

Their installation instructions are:

```
cp /usr/share/doc/arbtt/examples/arbtt-capture.desktop ~/.config/autostart/
```

So it seems more like a per-user thing. Have you looked at systemd user services?
