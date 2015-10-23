From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime3: make sublime text work with pkexec and gksudo
Date: Fri, 23 Oct 2015 21:59:48 +0000
Message-ID: <10517.c150702971@nixpkgs.nixlore.dev>
In-Reply-To: <10517@nixpkgs.nixlore.dev>
References: <10517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10517#issuecomment-150702971
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why we can't just rewrite strings in binary is that if you change the length of the string then you'll essentially shift all bytes after that point. I believe most, if not all executable formats including ELF are very sensitive to this kind of change and it will corrupt file (most likely you'll get SIGSEGV).

But usually strings in binary are C-strings, so we can shorten them by replacing unnecessary bytes with \0. So I changed `/bin/cp` to `cp` and left pkexec/gksudo to figure out actual file path by searching in  PATH.

We can't do the same with gksudo/pkexec because sublime_text tries to make `stat` syscal before calling them and stat requires full path. But we can't rewrite `/usr/bin/gksudo` to full path (`/nix/store/.../bin/gksudo`) because it's too long.

I know, it's all dirty tricks, but there is not so much that you can do with compiled binary.
