From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix TMUX_TMPDIR on OSX
Date: Thu, 26 May 2016 11:43:44 +0000
Message-ID: <15693.c221848741@nixpkgs.nixlore.dev>
In-Reply-To: <15693@nixpkgs.nixlore.dev>
References: <15693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15693#issuecomment-221848741
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it depends on what the purpose is of the wrapper. One could easily be lead to assume, that since the current `wrapProgram` pretty much only has options for setting variables, that it's all it should do instead of turning things into scripting hell. But moving things into the `nixos` module wouldn't really change this much - we would still have a wrapper script that sets the variable.

I personally think that we should set this variable. `/run/user/user_id` is meant for things like sockets and is private by default instead of throwing things into `/tmp`.
