From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshuttle: 0.71 -> 0.73
Date: Mon, 11 Jan 2016 02:17:33 +0000
Message-ID: <12269.c170417563@nixpkgs.nixlore.dev>
In-Reply-To: <12269@nixpkgs.nixlore.dev>
References: <12269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12269#issuecomment-170417563
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zimbatm: I had the homebrew version installed. I'm still getting the following issue:
>
> ```
> $ sshuttle -r modulo.zimbatm.com -v 0.0.0.0/0
> Starting sshuttle proxy.
> [local sudo] Password:
> <snip>
> ```
I'm going to hazard the guess that calling
```
$ sudo sshuttle -r modulo.zimbatm.com -v 0.0.0.0/0
```
directly works fine, because that's what happens here: `lib/python2.7/site-packages/sshuttle/client.py` tries to be — well, let's call it ‘clever’ by executing `sudo ${python} sshuttle` itself (line 167). And `${python}` can't find `shuttle` as well as the shell does.

The dirty hack of simply removing that line's `sys.executable,` fixed that for me, although there's probably a nicer way to tell `${python}` where to search for its `argv[1]`.
