From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-5.4.2 eats unterminated line in command output
Date: Sat, 07 Oct 2017 13:20:05 +0000
Message-ID: <30121.c334934635@nixpkgs.nixlore.dev>
In-Reply-To: <30121@nixpkgs.nixlore.dev>
References: <30121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30121#issuecomment-334934635
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More investigation needed but after stumbling on this:

https://www.bountysource.com/issues/48757141-failure-to-output-content-without-newline

I added `setopt prompt_sp` to my `~/.zshrc` (well I added it to the list) and this seems to work now.

Inclined to say "working as expected" but I'm not sure if there are things to patch up re:themes and such.
