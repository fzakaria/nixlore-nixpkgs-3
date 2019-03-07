From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] NixOS Xorg service: should we remove `intel` from default `videoDrivers`
Date: Thu, 07 Mar 2019 12:07:43 +0000
Message-ID: <55520.c470501591@nixpkgs.nixlore.dev>
In-Reply-To: <55520@nixpkgs.nixlore.dev>
References: <55520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55520#issuecomment-470501591
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another regression is that `xbacklight` doesn't work with the `modesetting` driver:

```
xbacklight -set 10
No outputs have backlight property
```

There is a 3 year old ticket for this: https://bugs.freedesktop.org/show_bug.cgi?id=96572#c15

A [workaround](https://bugs.freedesktop.org/show_bug.cgi?id=96572#c15) is to use the `/sys` interface directly. Another one is using `brightnessctl`.
