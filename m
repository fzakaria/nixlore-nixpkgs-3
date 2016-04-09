From: "kototama" <kototama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra failing to start on 16.03
Date: Sat, 09 Apr 2016 19:54:01 +0000
Message-ID: <14540.c207843507@nixpkgs.nixlore.dev>
In-Reply-To: <14540@nixpkgs.nixlore.dev>
References: <14540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14540#issuecomment-207843507
X-GitHub-Login: kototama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should not crash your X session. `xpra start :222` should starts in the background, you could then do something like that to launch a program on the xpra display:

```
$ xpra attach :222
$ DISPLAY=:222 xterm
```
