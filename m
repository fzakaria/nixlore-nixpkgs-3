From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KSycoca database breaks when XDG_DATA_DIRS is too large
Date: Thu, 28 Apr 2016 14:12:34 +0000
Message-ID: <15044.c215436169@nixpkgs.nixlore.dev>
In-Reply-To: <15044@nixpkgs.nixlore.dev>
References: <15044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15044#issuecomment-215436169
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A changed mtime also triggers a new cache run.
> For the normal shell, $HOME/.nix-profile/share, /nix/var/nix/profiles/default/share and /run/current-system/sw/share are used. A change in the contents of those dirs should give these directories a new mtime. When the mtime changes a new cache will be created.

That induces spurious cache regeneration if you do something like rollback to a previous generation. I can live with that, I guess.
