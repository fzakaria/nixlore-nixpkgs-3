From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't set shells as default whenever enabled
Date: Sat, 25 Jan 2014 16:34:51 +0000
Message-ID: <1576.c33292935@nixpkgs.nixlore.dev>
In-Reply-To: <1576@nixpkgs.nixlore.dev>
References: <1576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1576#issuecomment-33292935
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is this:

If you want to use the Bash or Zsh shells, you must set `programs.bash.enable` or `programs.zsh.enable` to `true`, respectively. Here "use" does not necessarily mean "set as default login shell"; these configuration options need to be enabled if you simply want to have a working `bash`/`zsh` executable. However, setting these configuration options tries to make that shell the default login shell. I don't think that's the right thing to do: just because I want a working Zsh shell installed on my system doesn't mean I want it to be the default. So, this patch adds the options `programs.bash.default` and `programs.zsh.default` which, when `true`, set the respective shell as the default. Now, just setting `enable = true` doesn't set the shell as the default shell.
