From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberrypifw binaries do not work on raspberrypi3
Date: Mon, 02 Oct 2017 21:41:46 +0000
Message-ID: <30026.c333673626@nixpkgs.nixlore.dev>
In-Reply-To: <30026@nixpkgs.nixlore.dev>
References: <30026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30026#issuecomment-333673626
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does patchelf on 32-bit arm executable and set a 64-bit link-loader (on aarch64):

```
$ file vcgencmd
vcgencmd: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-armhf.so.3, for GNU/Linux 2.6.32, not stripped
```

Do we have 32-bit infrastructure for arm like we have on x86?
