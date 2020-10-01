From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xbacklight reports "No outputs have backlight property"
Date: Thu, 01 Oct 2020 04:52:43 +0000
Message-ID: <59927.c701882850@nixpkgs.nixlore.dev>
In-Reply-To: <59927@nixpkgs.nixlore.dev>
References: <59927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59927#issuecomment-701882850
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future searchers... @Luis-Hebendanz 's [comment above](https://github.com/NixOS/nixpkgs/issues/59927#issuecomment-485141310) got me 90% there, but I initially received the error:

```
/run/current-system/sw/bin/xbacklight: [Errno 13] Permission denied: '/sys/class/backlight/intel_backlight/brightness'
```

It was easy enough to `chown` the file to `root:video` and `chmod` it to `0664`. This, combined with the above, solved the problem for me.
