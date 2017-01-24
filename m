From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Tue, 24 Jan 2017 21:48:14 +0000
Message-ID: <21495.c274949591@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-274949591
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire @anderspapitto I would be really interested in such a guide.

So far everything works if I use a global env (`nix-env -f ./ghc-env.nix -i`). It even feels snappier compared to "classic stack.yaml".

Unfortunately this is not really flexible because it requires me to install/erase ghc-env whenever I switch from one project to another (or to use a `ghc-env` that would work for every project which is not always possible).

Ideally I would like to make it work within a shell with something like `nix-shell -p 'import ./ghc-env.nix`. Unfortunately as soon as I do that, if `stack build` or even `stack ghci` work flawlessly, launching emacs in the shell and trying `intero` fails (intero won't boot). What should I do (I am using spacemacs) ?

PS: There has been a recent thread on reddit on that very subject and according to @ElvishJerricco  the recipe described here fails short as soon as you want a nix sandbox per project.
