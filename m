From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion package doesn't work on (non-NixOS) Linuxes
Date: Sun, 05 Aug 2018 17:29:56 +0000
Message-ID: <44434.c410535172@nixpkgs.nixlore.dev>
In-Reply-To: <44434@nixpkgs.nixlore.dev>
References: <44434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44434#issuecomment-410535172
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's really strange. Does this work ([relevant code in bash-completion](https://github.com/scop/bash-completion/blob/master/bash_completion#L2030))?
```bash
export BASH_COMPLETION_USER_DIR=$HOME/.nix-profile/share/bash-completion/completions
```

You're getting completion from eg. `/usr/share`?

You could check `complete -p | grep -- -D` which should output something like this `complete -F _completion_loader -D`. I guess there's a chance there's something else hogging the default completion (not sure why, but worth checking I guess). Then you can check `type _completion_loader` and `type __load_completion` to see if you're getting code that looks sane.
