From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/php: init new php module for command line usage
Date: Sat, 09 Feb 2019 21:08:34 +0000
Message-ID: <55460.c462079568@nixpkgs.nixlore.dev>
In-Reply-To: <55460@nixpkgs.nixlore.dev>
References: <55460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55460#issuecomment-462079568
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recompile PHP all the time, all changes are happening in a `symlinkJoin` (well, except for my custom configure flags). The main benefit from this IMHO is that this feature isn't tied to NixOS.

You could implement this as well in `nixpkgs` by adding e.g. a `wrapper.nix` which contains the `symlinkJoin` expression and reference the `default.nix` as `php-unwrapped` (to ensure that the PHP package itself is still overridable). An example for this approach is the `rofi` package in `./pkgs/applications/misc/rofi`.

But don't get me wrong, this is mainly a suggestion how I'd like to prefer this (as someone using PHP quite regularly in his job currently), it's still possible that other maitainers disagree with me :)
