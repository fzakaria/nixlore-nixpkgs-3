From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Customizing vim breaks gvim and xxd symlinks
Date: Tue, 25 Jan 2022 10:46:03 +0000
Message-ID: <25970.c1021051683@nixpkgs.nixlore.dev>
In-Reply-To: <25970@nixpkgs.nixlore.dev>
References: <25970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25970#issuecomment-1021051683
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure the way to fix this is to pass `wrapGui = true`:
> 
> https://github.com/NixOS/nixpkgs/blob/1c145df9ae6f06d96e1e3127011ec3513b09dd3e/pkgs/misc/vim-plugins/vim-utils.nix#L438
> 
> (though I have only tested with home-manager's home.packages, not environment.systemPackages, so there could be some difference).

Thank you.

I can confirm that fixes the problem for `gvim`.
`gvimdiff` is still not working but I'll close the ticket since it was specifically about `gvim` and `xxd`.
