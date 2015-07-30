From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: init at 3.2
Date: Thu, 30 Jul 2015 23:32:03 +0000
Message-ID: <8937.c126521003@nixpkgs.nixlore.dev>
In-Reply-To: <8937@nixpkgs.nixlore.dev>
References: <8937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8937#issuecomment-126521003
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! It now installs cleanly. Almost there...

```
$ strings `which entr` | grep /bin
/bin/cat
/usr/bin/clear
```

These should be substituted with `${coreutils}/bin/cat` and `${ncurses}/bin/clear`, respectively, for the package to be properly deterministic. Both `entr.c` and `entr.1` need patching, though I shouldn't include the paths at all in the man page.
