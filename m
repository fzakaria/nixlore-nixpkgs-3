From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build libgda on darwin due to itstool error
Date: Tue, 19 Nov 2019 22:12:20 +0000
Message-ID: <73762.c555740169@nixpkgs.nixlore.dev>
In-Reply-To: <73762@nixpkgs.nixlore.dev>
References: <73762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73762#issuecomment-555740169
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sigh, it's always Darwin.
> 
> I suggest using `--without-help` as suggested by @lavoiesl. Darwin maintainers need to work on a way to support these wrappers instead of us having to find ways for things to work on Darwin.

@FRidh I believe it's fundamentally disallowed, shell scripts cannot be intrepreters on the shebang in darwin.  So going forward we'd need to have `makeWrapper` produce binary executables.
I've already make changes in gtk-doc for this exact reason, to allow it to run on darwin.
