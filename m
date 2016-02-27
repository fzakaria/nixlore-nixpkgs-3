From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing icons in tortoisehg toolbar
Date: Sat, 27 Feb 2016 21:08:54 +0000
Message-ID: <13507.c189726326@nixpkgs.nixlore.dev>
In-Reply-To: <13507@nixpkgs.nixlore.dev>
References: <13507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13507#issuecomment-189726326
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace shows:

```
stat("/usr/share/icons/gnome/16x16/actions/go-home.png", {st_mode=S_IFREG|0644, st_size=672, ...}) = 0
...
stat("/usr/share/icons/gnome/16x16/actions/go-to-rev.png", 0x7ffe68d22e30) = -1 ENOENT (No such file or directory)
```

There are lots more similar entries. [thg-trace.txt.gz](https://github.com/NixOS/nixpkgs/files/149561/thg-trace.txt.gz) is attached. To summarize:

```
$ grep icons thg-trace.txt |grep 'ENOENT'|wc
  34736  347360 4185116
$ grep icons thg-trace.txt |grep '= 0'|wc
     74     444    7853
```
