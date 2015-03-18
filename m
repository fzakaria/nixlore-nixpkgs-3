From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure problem was really a user nixos setup problem!
Date: Wed, 18 Mar 2015 23:25:48 +0000
Message-ID: <6879.c83222568@nixpkgs.nixlore.dev>
In-Reply-To: <6879@nixpkgs.nixlore.dev>
References: <6879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6879#issuecomment-83222568
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >    Are you using program.zsh.enable = true in your configuration.nix?
> >   If no, try it out and you might no longer need ~/.zshenv
> 
> No.
> Trying right now!

It works!

Here are my steps, on dagobah box:
- remove ~/.zshenv
- update configuration.nix to add the attribute you mention.
- rebuild nixos configuration 

On lenovo, trigger nix-copy-closure command.

And it works!

So definitely a problem on my side!

Thanks!
Definitely a better approach!
