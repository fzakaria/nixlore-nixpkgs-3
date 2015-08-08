From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio fails to build plugins downloaded from plugins repository
Date: Sat, 08 Aug 2015 10:38:26 +0000
Message-ID: <9163.c128952001@nixpkgs.nixlore.dev>
In-Reply-To: <9163@nixpkgs.nixlore.dev>
References: <9163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9163#issuecomment-128952001
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `make` is part of our standard environment, that tool cannot possibly be missing from the build

I was referring to the runtime dependency here when you want to install additional plugins after RStudio has been installed, not the actual build time of RStudio. `make` is not available in my terminal (and thus probably also not available to RStudio) without an explicit `nix-env -i gnumake`

Hmm, [`makeWrapper`](https://nixos.org/wiki/Nix_Runtime_Environment_Wrapper) seems to provide links to runtime dependencies, maybe that could be used.
