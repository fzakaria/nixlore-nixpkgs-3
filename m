From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcec fails to communicate via HDMI-CEC on Raspberry Pi 3B
Date: Fri, 22 May 2020 12:54:23 +0000
Message-ID: <88299.c632676081@nixpkgs.nixlore.dev>
In-Reply-To: <88299@nixpkgs.nixlore.dev>
References: <88299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88299#issuecomment-632676081
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's understandable. If you want to try it out from the shell, try the following on your RPi

```
$ nix-shell -p 'libcec.override { inherit libraspberrypi; }'
```

I'm not completely confident, but I suspect that you could make this work with `nix-env` too -- I do not use this tool myself.

As this is the intended usage, I'm going to close this issue -- there are a number of packages with this kind of override-enabled flag, and they could probably be signposted better, but that's a different discussion.
