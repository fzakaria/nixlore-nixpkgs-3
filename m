From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Sun, 24 Jul 2016 18:31:14 +0000
Message-ID: <17170.c234793635@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234793635
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's private data, so no, sorry, I cannot paste these online.

It is funny that this little patch revert fixed the issue for me, though. I just rebuild my system with the patch reverted and it seems to fix the issue completely, with both nvim and vim.

I would say this is a really hard one, as the bug depends on a very specific set of things, like vimrc, xterm compiletime settings and maybe even other things we did not discover yet.

---

I really think that xterm is buggy here. I cannot think of some issue that crashes _both_ vim and nvim so hard that xterm gets killed. The strace output of nvim tells us that it gets a SIGHUB:

```
Vim: Caught deadly signal 'SIGHUP'
```

which might be from when xterm crashes. So I really think the compiletime settings of xterm bring in buggy code which gets triggered by vim/nvim sending some commands to xterm.

A funny side-note is also that when I start an xterm by calling `xterm` on the commandline (inside a non-buggy or buggy xterm, doesn't matter) - I cannot reproduce the issue. Or at least the issue wasn't reproducible this way _by now_.
