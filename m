From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: take withExtraPackages and add them to the PATH
Date: Wed, 31 Oct 2018 17:15:52 +0000
Message-ID: <49498.c434772579@nixpkgs.nixlore.dev>
In-Reply-To: <49498@nixpkgs.nixlore.dev>
References: <49498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49498#issuecomment-434772579
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed this with @Mic92 on IRC, and the best approach is to patch the vim-go plugin instead of vim/neovim to point to the binaries. See discussion below:
```
10:04 <yl[m]> What's the best way to make available binaries to neovim? I opened https://github.com/NixOS/nixpkgs/pull/49498/files yesterday for my attempt but I'm still unsure if this is the best way. cc clever, infinisil, Mic92.
10:06 <Mic92> yl[m]: adding go to the PATH might be not always the best solution, because there might be different versions required depending on the projects.
10:07 <yl[m]> Mic92: I'm not trying to add go, but goimports, gotools and such. These are required by vim-go vim plugin. Are you suggesting that every project should provide neovim dependencies?
10:08 <Mic92> yl[m]: ok. this might make sense. We probably need a way to propagated packages from plugins to vim's PATH.
10:08 <Mic92> like this was done for ruby.
10:08 <Mic92> the current approach was to patch plugins instead.
10:09 <yl[m]> oh, in the override? 
10:10 <Mic92> yl[m]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/overrides.nix
10:10 <yl[m]> yea I'm looking at it
10:10 <yl[m]> hmmm
10:11 <Mic92> yl[m]: in theory we could add packages there that are meant for propagating
10:11 <yl[m]> this might work. The vim-go plugin looks for go binaries in $GOBIN. I might just replace `$GOBIN` with the makeBinPath that I have
10:12 <yl[m]> https://github.com/fatih/vim-go/blob/155836d47052ea9c9bac81ba3e937f6f22c8e384/autoload/go/path.vim#L131-L139
10:12 <Mic92> yl[m]: it could be also set in the vimrc configuration
10:12 <Mic92> if that is supported
10:13 <yl[m]> it might `let bin_path = go#config#BinPath()`
10:13 <yl[m]> I have to track down where that is in the config
```
