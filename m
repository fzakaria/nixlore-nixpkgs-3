From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature request] Extensible submodules
Date: Thu, 06 Apr 2017 11:14:45 +0000
Message-ID: <24653.c292142556@nixpkgs.nixlore.dev>
In-Reply-To: <24653@nixpkgs.nixlore.dev>
References: <24653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24653#issuecomment-292142556
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last two modules use options argument, which is marked "obsolete" in lib/options.nix.

Correct, but I think this remark is even more obsolete as it is refering to `types.optionSet`, that is the submodules ancestor and also obsolete :)
If you are interested, the logic used to merge submodules is in [`mergeOptionDecls` in `lib/module.nix`](https://github.com/NixOS/nixpkgs/blob/212efab7ace3b6a42f7955bf48286c78e218bfa0/lib/modules.nix#L242-L280).

I suppose that there might be something to do by moving the submodule merging logic to the the type level like done with [extensible option types](http://nixos.org/nixos/manual/index.html#sec-option-declarations-eot), but submodules are still a wild beast to me.
