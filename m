From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Wed, 29 Apr 2020 19:17:40 +0000
Message-ID: <85982.c621410420@nixpkgs.nixlore.dev>
In-Reply-To: <85982@nixpkgs.nixlore.dev>
References: <85982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85982#issuecomment-621410420
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PAGER='less -R'` failing is an issue with bat-extras. It's treating the env var as a command name, not as a shell string.

`batman` doesn't invoke the pager directly, but it does use it to construct the `BAT_PAGER` env var for `bat` to use. Unfortunately since the script is interpreting `PAGER` it still isn't handling `less -R` correctly so it's effectively doing `BAT_PAGER="'less -R'"`, and `bat` handles a garbage pager by disabling paging.

Which is to say, if you set `PAGER=less` then things should page correctly. If you clear `PAGER` entirely then paging should mostly work except `batgrep` doesn't page at all if `PAGER` or `BAT_PAGER` isn't set.

All of this is upstream functionality, not a consequence of this package. The behavior differs from https://github.com/NixOS/nixpkgs/pull/85836 in that that PR blindly overwrite `PAGER` to be `less` for `batgrep` and `batwatch` (but would be expected to have the same issue with `batman`).
