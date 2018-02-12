From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Mon, 12 Feb 2018 23:30:40 +0000
Message-ID: <34167.c365099345@nixpkgs.nixlore.dev>
In-Reply-To: <34167@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#issuecomment-365099345
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi, on my setup this fails with 

```
DEBUG:Screenkey:Options loaded.
DEBUG:Screenkey:Restarting LabelManager.
DEBUG:Screenkey:Thread started.
DEBUG:Screenkey:Restarting LabelManager.
Exception in thread Thread-1:
Traceback (most recent call last):
  File /nix/store/i3bx1iw2d0i3vh9sa1nf92ynlrw324w8-python-2.7.14/lib/python2.7/threading.py, line 801, in __bootstrap_inner
    self.run()
  File /nix/store/r7dqmjgcp6y72939rwsm0x941k7kd78y-screenkey-0.9/lib/python2.7/site-packages/Screenkey/keylistener.py, line 245, in run
    raise Exception(Cannot initialize input method)
Exception: Cannot initialize input method

zsh: terminated  ./result/bin/screenkey -d
```
It fails on the XopenIM call which I resolved in my old PR ( #34898) by unsetting `XMODIFIERS`. Using `wrapProgram` I kind of know how to do this the "right" way more or less, but with `wrapGAppsHook` I figured appending to `gappsWrapperArgs` would suffice eventhough there aren't any examples of unsetting variables this way in the entire nixpkgs repository so far... or my grep was lousy.

I proposed a [PR](https://github.com/rasendubi/nixpkgs/pull/1) to this PR to keep some work of @rasendubi's shoulders. I understand it's been much 😅, so @jtojnar and @dotlambda please weigh in on this and provide some feedback. I'm not familiar with unsetting variables using the `wrapsGAppsHook` helper, so the proposed change may not be idiomatic or "clean" in which case I'd like to know how to clean things up :wink:
