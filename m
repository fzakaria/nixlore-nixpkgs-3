From: "yegle" <yegle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Mon, 02 Apr 2018 18:23:41 +0000
Message-ID: <34308.c378001437@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-378001437
X-GitHub-Login: yegle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 No, weechat still cannot find aspell dicts.

One attempted workaround was to add `dict-dir path/to/my/dicts/directory` to `~/.aspell.conf`. After that, when I run `strace aspell dump dicts` I can see it does read `~/.aspell.conf` but there's no attempt to open `path/to/my/dicts/directory`. I'm not familiar with `aspell` to debug further.
