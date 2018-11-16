From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autojump: new program.autojump.enable flag to automatically load autojump
Date: Fri, 16 Nov 2018 22:05:53 +0000
Message-ID: <47334.c439543668@nixpkgs.nixlore.dev>
In-Reply-To: <47334@nixpkgs.nixlore.dev>
References: <47334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47334#issuecomment-439543668
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are pros and cons for a module:
Pros:
- the module should be the responsibility of the plugin maintainer, and does not pollute the zsh/bash/fish builders
- we can imagine similar situations for other modules (thefuck uses the same approach). If all plugins must be taken care of at the bash/zsh level, it might quickly become a mess to maintain.
Cons:
- too many small modules... but is it really a problem?
