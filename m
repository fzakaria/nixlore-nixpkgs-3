From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 05 Jul 2018 05:37:09 +0000
Message-ID: <41261.c402611254@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-402611254
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while trying on my host, I keep getting this  kind of error:
```
$ sudo mn -vdebug
Starting shell [mnexec -cd env PS1= bash --norc --noediting -is mininet:s1]
shell wth pid [2220]*** s1 : ('unset HISTFILE; stty -echo; set +m',)
sendCmd: unset HISTFILE; stty -echo; set +m
unset HISTFILE; stty -echo; set +m

added intf lo (0) to node s1
*** s1 : ('ifconfig', 'lo', 'up')
sendCmd: ifconfig lo up
lo        Link encap:Local Loopback
          inet addr:127.0.0.1  Bcast:0.0.0.0  Mask:255.0.0.0
          UP LOOPBACK RUNNING  MTU:65536  Metric:1
          RX packets:131 errors:0 dropped:0 overruns:0 frame:0
          TX packets:131 errors:0 dropped:0 overruns:0 carrier:0
          collisions:0 txqueuelen:1000
          RX bytes:9780  TX bytes:9780

```
In this case mininet command is said to fail because `ifconfig lo up` returns some output.
If I type in my term "ifconfig lo up" then I don't have any output. I wonder if it can be due to some nixos oddity (like the security wrapper).

EDIT: and also mininet works within a VM, it's just on my host that for some reason it can't run `ifconfig lo up` successfully
