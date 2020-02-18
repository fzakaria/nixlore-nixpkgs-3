From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh completion/fpath not set in mosh/tmux
Date: Tue, 18 Feb 2020 15:07:14 +0000
Message-ID: <80437.c587505700@nixpkgs.nixlore.dev>
In-Reply-To: <80437@nixpkgs.nixlore.dev>
References: <80437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80437#issuecomment-587505700
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently zshenv by default only set fpath and HELPDIR without exporting them. 
A parent shell would also not set those variables usually as they are shell local.

It also sources a file called set-environment but this is protected by an environment variable called `__NIXOS_SET_ENVIRONMENT_DONE`. Hence any modification done by the parent shell should persist as long as __NIXOS_SET_ENVIRONMENT_DONE is not unset.

This behavior deviates from what we do in bashrc and breaks common setups such as tmux/mosh or screen. Hence I would revert it.
