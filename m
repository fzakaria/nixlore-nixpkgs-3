From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 12:25:54 +0000
Message-ID: <64209.c508071059@nixpkgs.nixlore.dev>
In-Reply-To: <64209@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209#issuecomment-508071059
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc IMO your example is not a realistic threat model: if the attacking program can replace `vim`, it can replace `sudo` with `myevilsudo` just as well (ie. something that would be a wrapper around `sudo` but also installs a backdoor or similar).

OTOH, for a user with restricted sudo access (including, presumedly, no `nix`, otherwise it wouldn't be restricted), the patch does totally make sense to me: the user with something like `[...] = (ALL) /run/current-system/sw/bin/something --foobar`, assuming `something` does `system("foobar")`, could execute whatever they want as root by sending in a $PATH that includes their own evil `foobar` without this patch.
