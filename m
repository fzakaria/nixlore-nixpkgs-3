From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim pager prevents the automatic update of plugins requires typing
Date: Wed, 11 Apr 2018 23:47:07 +0000
Message-ID: <38748.c380630075@nixpkgs.nixlore.dev>
In-Reply-To: <38748@nixpkgs.nixlore.dev>
References: <38748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38748#issuecomment-380630075
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this too, I forget what I did to resolve it.  I believe the "</dev/null" is an attempt to address this, I'm not sure what the story is there (why doesn't it work, if it did previously?).

My shell history contains:
```console
$ nix run -I nixpkgs=$HOME/nixpkgs nixpkgs.vimPlugins.pluginnames2nix -c vim-plugin-names-to-nix </dev/null
```
Which is probably equivalent to what you're doing (err note how I set `nixpkgs=`, that's specific to my checkout location) if the `< /dev/null` is moved outside the quoted argument to `--command`? Might be worth trying that...

It seems to resolve the pager issue but it's still running so I haven't checked if at the end the new metadata is in a working vim instance or not...
