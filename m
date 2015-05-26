From: "jtanguy" <jtanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3 build is broken
Date: Tue, 26 May 2015 16:57:58 +0000
Message-ID: <7957.c105602118@nixpkgs.nixlore.dev>
In-Reply-To: <7957@nixpkgs.nixlore.dev>
References: <7957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7957#issuecomment-105602118
X-GitHub-Login: jtanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `git` is called to create the output directory for the test results. It does not seem to be critical, as [some builds](https://hydra.nixos.org/build/22205123) do not fail.

On my machine, the tests fail because Xephyr could not open a host display and then segfaults.

```
running tests
Starting 1 Xephyr instances, starting at :100...
Can't exec "git": No such file or directory at ./complete-run.pl line 111.
Use of uninitialized value in concatenation (.) or string at ./complete-run.pl line 111.
Could not connect to display :100
/nix/store/hjs76xikir4s51wdi21i0k3wc1qx86ca-xvfb-run/bin/.xvfb-run-wrapped: line 170:  7466 Segmentation fault      DISPLAY=:$SERVERNUM XAUTHORITY=$AUTHFILE "$@" 2>&1

Xephyr cannot open host display. Is DISPLAY set?
builder for ‘/nix/store/ch1myzv4nzy2gyk448p6jnizcvcin3fw-i3-4.10.2.drv’ failed with exit code 1
```

I'm running nixos "15.06pre62649.f93a8ee" in a virtualbox guest.
