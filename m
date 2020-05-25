From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Mon, 25 May 2020 01:30:20 +0000
Message-ID: <88821.c633334778@nixpkgs.nixlore.dev>
In-Reply-To: <88821@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#issuecomment-633334778
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no explicit license statement or copyright waiver in the repository that I can see

From what I've been told on their Discord server there's none provided, i assumed it was public domain. ![image](https://user-images.githubusercontent.com/41924494/82770137-acefad80-9e37-11ea-93a4-0b0fe74dd170.png)

However, when i just looked into this, it seems the [AUR PKGBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=sm64pc-git#n9) says it's MIT. Not sure what to do here. 

And yes, just providing the entire thing (in binary form or something) would be very legally questionable, but since the user supplies the ROM here, and we're not hosting anything copyrighted i think it should be totally fine.

> It seems like the `extract_assets.py` script supports multiple versions of the ROM, whereas fixing the hash in the package means you can only use one specific release.

Indeed, i wanted to support this, and as you said not use a direct hash, but i wasn't sure how to go about it. I've based the user input of the rom on [mathematica](https://github.com/NixOS/nixpkgs/blob/3c4096f18bde58a6d7f2edc4defea2765e0b496f/pkgs/applications/science/math/mathematica/9.nix#L28), as im not aware of a better way to do this.
