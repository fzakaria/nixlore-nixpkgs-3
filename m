From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option is already decklared
Date: Thu, 03 Oct 2019 11:57:50 +0000
Message-ID: <69913.c537914042@nixpkgs.nixlore.dev>
In-Reply-To: <69913@nixpkgs.nixlore.dev>
References: <69913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69913#issuecomment-537914042
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  But what if I want different $PS1 for different users?

The NixOS module system is responsible for system-wide configuration. You *could* implement this with some hacks like `if [ "$(whoami)" = "foo" ]; then export PS1='bar'; fi`, but I'd actually recommend  to define a PS1 for each user locally. If you'd like to manage this with Nix as well, you might want to take a closer look at home-manager: https://github.com/rycee/home-manager
