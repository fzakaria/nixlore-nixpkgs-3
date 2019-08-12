From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: turn filetype and syntax before sourcing the plugins
Date: Mon, 12 Aug 2019 20:56:23 +0000
Message-ID: <66536.c520592122@nixpkgs.nixlore.dev>
In-Reply-To: <66536@nixpkgs.nixlore.dev>
References: <66536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66536#issuecomment-520592122
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure this is a good idea. The [issue](https://github.com/neovim/neovim/pull/6596) linked by @gloaming mentions that they
> 
>     * are not sure if `filetype on` can be completely undone
> 
>     * each `filetype on` adds ~100ms overhead

We already had it in the vimRC. I merely moved it to the top.

EDIT: I see what you mean, sorry for missing your point. Another way to solve this is to enable this patch only for the manifest generation. It might still break the result vim. I'll give it a shot.
