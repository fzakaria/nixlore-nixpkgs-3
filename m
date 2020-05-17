From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: How to package the scripts in contrib/
Date: Sun, 17 May 2020 17:45:32 +0000
Message-ID: <87979.c629834931@nixpkgs.nixlore.dev>
In-Reply-To: <87979@nixpkgs.nixlore.dev>
References: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979#issuecomment-629834931
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the intention to restrict this to stuff from `sway/contrib/`?

I thought so, but now that you mention it we could drop that restriction and use e.g. `swayUtils` (as you've suggested).

> in that case, having it be `sway.contrib` makes that very clear.

I didn't look into this but AFAIK `sway.contrib` will unfortunately not work as desired since we cannot use `recurseIntoAttrs` for `sway`(?) and therefore the sub-packages wouldn't be discoverable via `nix search` etc (though there might be another way to do this).
