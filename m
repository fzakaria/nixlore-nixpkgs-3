From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Tue, 03 Apr 2018 02:11:06 +0000
Message-ID: <34308.c378105319@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-378105319
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get it working with both enchant and aspell yesterday. It's
not the nicest solution as it involves patching weechat. I'll upload my nix
expression tonight and think about getting something merged upstream.

On Tue, 3 Apr 2018, 02:23 Yuchen Ying, <notifications@github.com> wrote:

> @expipiplus1 <https://github.com/expipiplus1> No, weechat still cannot
> find aspell dicts.
>
> One attempted workaround was to add dict-dir path/to/my/dicts/directory
> to ~/.aspell.conf. After that, when I run strace aspell dump dicts I can
> see it does read ~/.aspell.conf but there's no attempt to open
> path/to/my/dicts/directory. I'm not familiar with aspell to debug further.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-378001437>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AA0U3Od1Y1sLhTaq3nvOclYSAkMy8WMXks5tkmyxgaJpZM4Ru_-M>
> .
>
