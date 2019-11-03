From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: bugfix: add markdown to inputs
Date: Sun, 03 Nov 2019 17:57:20 +0000
Message-ID: <72726.c549162231@nixpkgs.nixlore.dev>
In-Reply-To: <72726@nixpkgs.nixlore.dev>
References: <72726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72726#issuecomment-549162231
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure if this needs a backport on 19.09.
> > One could run the executable off of that channel like
> > ```
> > nix run -f channel:nixos-19.09 calibre -c calibre
> > ```
> > 
> > 
> > and see if markdown things are working.
> 
> @worldofpeace a backport to 19.09 is needed.
> 
> this fails:
> 
> ```
> nix run -f channel:nixos-19.09 calibre -c calibre
> ```
> 
> this works:
> 
> ```
> nix run -I ~/Projects/NixOS/ nixpkgs.calibre -c calibre
> ```

Thanks for checking. I've backported it in 6c2f097e92fc37fdb7a82564353658b45fc97945.
