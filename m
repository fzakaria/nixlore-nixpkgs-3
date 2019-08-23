From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Fri, 23 Aug 2019 11:16:03 +0000
Message-ID: <38535.c524276917@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-524276917
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, the current statement of the problem should be a WONTFIX.

Firstly, IMHO, the default zsh prompt is unusable: no username, no path, no return code, nothing, only a hostname.

Secondly, IMHO, NixOS modules exist to make hard to use things into easy to use things, with no configuration, when possible. Meanwhile, ZSH explicitly expects you to configure it. When you run it without any user configuration files present in $HOME it does not even give a shell, it just complains!

Thirdly, disabling parts of the configuration the NixOS module in question generates is trivial:

- you can `mkForce` any specific thing into nothingness,
- you can also do `echo setopt no_global_rcs >> ~/.zshenv` and then your shell will only load `/etc/zshenv` thus giving your specific user pretty much pristine unconfigured zsh (since `/etc/zshenv` does not configure anything you don't want configured even in a very customized setting) (though, now that I think about it, this fact should probably be noted directly at the top of the generated `/etc/zshrc`, since both the OP author and other people here seem to be unaware of such an option).

Hence, IMHO, this specific issue should be closed.

I'm not against changing `walters` to something different by default, though. But `walters` is a single-line prompt that is very similar to the default bash prompt. It also has all the things like `pwd` in `RPS1`, return code in `PS1` and so on by default. So, IMHO, `walters` is pretty much the ideal default adhering to "good enough and without surprises with no configuration" principle. I'm open to suggestions for less buggy alternatives adhering to the same principle, though.

But such suggestions, if there are any, should be done as separate PRs, IMHO.

So, to reiterate.

- The bugginess was worked-around with #66992.

- The OP and later complaints of "setting of the prompt has surprising effects on user configurations", IMHO, should be a WONTFIX for the aforementioned reasons.
