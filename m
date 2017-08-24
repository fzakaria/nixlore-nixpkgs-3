From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-completion
Date: Thu, 24 Aug 2017 17:28:39 +0000
Message-ID: <21443.c324702670@nixpkgs.nixlore.dev>
In-Reply-To: <21443@nixpkgs.nixlore.dev>
References: <21443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21443#issuecomment-324702670
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest the default to be something like `ZSH_CACHE_DIR=${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh` or `ZSH_CACHE_DIR=${XDG_CACHE_HOME:-$HOME/.cache}/zsh`? I believe this would be according to the XDG spec:
> $XDG_CACHE_HOME defines the base directory relative to which user specific non-essential data files should be stored. If $XDG_CACHE_HOME is either not set or empty, a default equal to $HOME/.cache should be used.
