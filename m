From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Sat, 07 Apr 2018 20:38:50 +0000
Message-ID: <38522.r110266486@nixpkgs.nixlore.dev>
In-Reply-To: <38522@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#pullrequestreview-110266486
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes made in `lib/modules.nix` sounds fine to me.

However, I will note that unless you are extending the module system you should probably not do that. 

Instead you can set the `_module.args.hmLib` attribute to whatever new set of library function you want to be added. The reason of having a `lib` attribute is only for getting the module system library functions without the `pkgs` attribute.
