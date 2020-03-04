From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Wed, 04 Mar 2020 20:39:52 +0000
Message-ID: <81207.c594823259@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-594823259
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, my understanding is that putting files in `/run/current-system/sw` requires creating a module for Ulauncher. Is that correct?
> 
> If so, should the `ulauncher` icons patch fallback to using hard-coded /nix/store paths if the package is installed without the module being enabled?

No it doesn't. That is because it's one of the directories that automatically gets linked from `environment.systemPackages`. Additionally, because we use `wrapGAppsHook`, this wraps `XDG_DATA_DIRS` to always have the nix store path `${ulauncher.out}/share`. So this is perfect to rely on.
