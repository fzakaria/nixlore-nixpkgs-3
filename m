From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB WWAN network-manager connection fails to start
Date: Thu, 31 Oct 2019 11:41:16 +0000
Message-ID: <72330.c548330891@nixpkgs.nixlore.dev>
In-Reply-To: <72330@nixpkgs.nixlore.dev>
References: <72330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72330#issuecomment-548330891
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what we figured out on IRC

> @evax 
>  I updated the ticket with some strace - it's looking in the wrong place it seems
>
> @worldofpeace 
>  it is indeed, and nothing is wrong with our build config. What's weird is we hardcode binaries the same way for everything and they work, but just for pppd it doesn't care about the build substituted one.
>  in strace, are there ENOENT for other binaries?
> 
> @evax 
> not in the trace I have (but I went straight to testing this)
> I did a ln -s `which pppd` /bin/pppd for now and I'm up and running
> 
> @worldofpeace 
> !!! how frightening
>
> @worldofpeace 
>  PPPD_PATH is missing in https://gitlab.freedesktop.org/NetworkManager/NetworkManager/blob/master/config.h.meson so it is always null
> I think I can make a patch upstream, and maybe forward you branch to test it with
> 
> @evax 
>  this is 1.18.4 though
>
> @worldofpeace 
>  I can make a branch variant for stable, they'll likely backport my patch anyway.
>
> @evax 
> ah I see, great, thanks a lot!

Will be doing what I promised :+1:
