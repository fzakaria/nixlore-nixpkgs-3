From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Mon, 18 May 2020 08:29:55 +0000
Message-ID: <88023.c630029022@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-630029022
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dislike including `-unstable` in the `pname` because it means changes that only touch the version of the software will change its `pname`, which seems to rather defeat the point of separating them out.
> 
> My preferred option would be as @eadwu said, just dropping the `-unstable` and using `version = "YYYY-MM-DD"`, but if I recall correctly `nix-env(1)` relies on it somehow?

I think the reason for having it in the first place is to differentiate between unstable and stable packages when using `nix-env -i` for imperative package management. I am not a fan of `nix-env` but it seems this feature is also not going away with newer versions of the [nix cli](https://github.com/NixOS/nix/issues/3579) so we need to keep the `-unstable-` part to not confuse `nix-env` when upgrading.
