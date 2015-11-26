From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions package and module support
Date: Thu, 26 Nov 2015 01:04:42 +0000
Message-ID: <11251.c159770190@nixpkgs.nixlore.dev>
In-Reply-To: <11251@nixpkgs.nixlore.dev>
References: <11251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11251#issuecomment-159770190
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My system doesn't have `/share/zsh/functions` and if yours does it's either a bug in some other package or it needs to be added to `$fpath` as well... using lib.getVersion sounds brittle, simple formatting changes could break it. `/share/zsh` doesn't have anything we don't want to link anyway (in the zsh package), so linking the whole thing shouldn't effect performance. I argume we play it safe and link `/share/zsh`
