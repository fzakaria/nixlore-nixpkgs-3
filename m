From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberrypifw binaries do not work on raspberrypi3
Date: Tue, 30 Oct 2018 14:55:55 +0000
Message-ID: <30026.c434334050@nixpkgs.nixlore.dev>
In-Reply-To: <30026@nixpkgs.nixlore.dev>
References: <30026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30026#issuecomment-434334050
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work now as of 18.09 and kernel 4.18.16:

```
$ sudo vcgencmd measure_temp
temp=37.6'C
```

Sidenote: Requires root access. Without, this fails with a misleading error message:
```
$ vcgencmd
VCHI initialization failed
```
