From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Speed up `nix-env -i`
Date: Sat, 28 Feb 2015 07:17:22 +0000
Message-ID: <6594.c76515009@nixpkgs.nixlore.dev>
In-Reply-To: <6594@nixpkgs.nixlore.dev>
References: <6594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6594#issuecomment-76515009
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's slightly tricky that `nix-env -i foo` might refer to a different package version than `nix-env -iA nixos.pkgs.foo` (even discounting the case when you have a differently-named channel or multiple channels).

It typically comes from the fact that defaults for package builders (using attribute names) are sometimes different than defaults for interactive usage (using package name), e.g. `bash` and `bashInteractive` attributes.

A general way to do this would be a supposedly easy extension of our `command-not-found` database.
