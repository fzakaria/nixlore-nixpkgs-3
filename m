From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-bridge: init at 2017-03-28
Date: Mon, 27 Aug 2018 08:54:07 +0000
Message-ID: <28738.c416160887@nixpkgs.nixlore.dev>
In-Reply-To: <28738@nixpkgs.nixlore.dev>
References: <28738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28738#issuecomment-416160887
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately not with this patch directly.

There's a difference between plugins and scripts in weechat and since https://github.com/weechat/weechat/pull/971 it's now possible to search for plugins at multiple locations, e.g. `~/.weechat` and a store path which bundles several plugins.
I currently work around this with a module that links everything into a single directory (https://gitlab.com/Ma27/nur-packages/blob/master/modules/weechat.nix#L95), however it's definetely a better solution to patch weechat accordingly (which I still have to at some time)
