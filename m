From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Wed, 07 May 2014 04:51:28 +0000
Message-ID: <2450.c42389315@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-42389315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @vucnat, this approach require user to set system-wide environment variable, IIUC currently we have no easy way to provide tips for users. 
Although it's a common feature of package manager:
- PKGBUILD of Archlinux do it in postinstall phase
- Guix will output some env setup if `native-search-path` is used by package

And because packages in user's profile usually come from different set of nixpkgs, the plugin and host package sometimes won't work toghther. I think we should port `system` profie's configuration model to user's profie.
- the core part of user-env build from a nix expr, just like `configuration.nix` for nixos, using options and config, and should contain the correct env vars setup in a profile for bash or something similary.
- the extra part is what `nix-env` do now, but we do not ensure the packages install by this way will works, and provide some tips for setup.
