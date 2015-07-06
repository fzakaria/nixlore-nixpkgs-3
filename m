From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tig: fails to run on Darwin
Date: Mon, 06 Jul 2015 03:56:05 +0000
Message-ID: <8660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8660
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` console
benley@clango:~$ tig
tig: Failed to create status window
```

After a bit of googling I get the impression that people think this may be a flaw in ncurses, but I haven't managed to pin it down.  Something to do with tig trying to create windows that are 0 lines high, which the ncurses api claims to allow but the code doesn't, maybe?

This happens in the unstable channel as well as master as of 806291b.  I also verified that it's not fixed upstream in the tig source.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8660
