From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroku toolbelt core plugins don't work
Date: Tue, 27 Oct 2015 13:34:35 +0000
Message-ID: <10298.c151497697@nixpkgs.nixlore.dev>
In-Reply-To: <10298@nixpkgs.nixlore.dev>
References: <10298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10298#issuecomment-151497697
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The toolbelt pulls a binary package of nodejs on runtime... :(

```
[joe@mybox:~/.heroku/node-v4.2.1-linux-x64]$ readelf -a bin/node |grep interpret
      [Requesting program interpreter: /lib64/ld-linux-x86-64.so.2]
  6198: 0000000000000000     0 FILE    LOCAL  DEFAULT  ABS interpreter-irregexp.cc
```
