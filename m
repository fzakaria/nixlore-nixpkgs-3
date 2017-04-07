From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Fri, 07 Apr 2017 23:01:00 +0000
Message-ID: <24717.c292671551@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-292671551
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that it can be hard to guess what parts a user wants and that there should be a flag in config.nix to set the default outputsToInstall, but at the same time these don't really seem like sane defaults right now. I think this is pretty bad for user experience on non NixOS platforms as a user who downloads Nix on Darwin right now can't even read the man pages to get started.

Also I should have been a little clearer about what I had tried in debugging this. I tried running `nix-env -iA nixpkgs.nix.man`, but that didn't install the man pages. It gave the following output and resulted in no perceivable difference in my ~/.nix-profile:

    +$ nix-env -iA nixpkgs.nix.man
    replacing old ‘nix-1.11.8’
    installing ‘nix-1.11.8’

So I think some flags should be added to ~/.nixpkgs/config.nix to allow users to specify a default outputsToInstall, but up till now the default was to install all ouputs. I think we should go back to installing all outputs by default for the sake of maintaining existing behavior and having a better user experience.
