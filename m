From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix TMUX_TMPDIR on OSX
Date: Thu, 26 May 2016 09:36:42 +0000
Message-ID: <15693.c221824318@nixpkgs.nixlore.dev>
In-Reply-To: <15693@nixpkgs.nixlore.dev>
References: <15693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15693#issuecomment-221824318
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan , I think a `getUserRuntimeDir` function would make perfect sense in general, but the problem in this case would still be that is evaluated at the time of package building and not runtime which may be different. So I think the ProperWay(tm) to handle this is instead to add support to the `wrapProgram` script to set something like `XDG_RUNTIME_DIR` in general way which can be then be used in the wrapper scripts.

I do not, however consider myself a capacity in the world of nix, so you probably want someone like @joachifm to chime in.

Maybe the first step should be to simply unbreak `tmux` on Mac?
