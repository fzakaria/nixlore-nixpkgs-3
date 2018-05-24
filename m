From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Thu, 24 May 2018 21:01:47 +0000
Message-ID: <40920.c391860746@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-391860746
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I'm currently using an altered `python` in `$PATH` (which contains `sixpdata` and `websocket_client` modules for `ensime`) I stumbled across another issue: what if I'm in a `nix-shell` (with a different python) and I simply want to edit a file with my VIM? Then the setup breaks again as VIM uses the Python from `$PATH` and yields an error message before opening (and makes ensime unusable).

As I already said, I'm open for further discussion (we can even make this behavior optional, right?), I'm just not sure if we want to use the "new" behavior of VIM 8.1 or keep the behavior of VIM 8.0 where the `python` from `vim_configurable.override { python = ... }` was used for plugins.
