From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: add wrapper testing for libGL
Date: Sat, 30 Dec 2017 22:43:41 +0000
Message-ID: <33213.c354572732@nixpkgs.nixlore.dev>
In-Reply-To: <33213@nixpkgs.nixlore.dev>
References: <33213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33213#issuecomment-354572732
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why it fails: it works in underlying `chrootenv` and `steam-run`:

```
$ ./chrootenv sh -c 'if [ -e /host/etc/NIXOS ]; then echo dakkon; fi'
dakkon
$ steam-run sh -c 'if [ -e /host/etc/NIXOS ]; then echo morte; fi'
morte
```

> Also, the HEREDOC leads to ugly indentations; what's your preference here?

It is just less error-prone: for example, if someone were to add another line to the message, with echo they would have to wrap it in `echo "..." > /dev/stderr` or something equivalent, while with heredoc they would just add another line. It's ugly syntactically, but semantically it's much prettier than the alternative, because it forms a single multi-line string, while echo presents itself as series of lines that only incidentally form a cohesive message.
