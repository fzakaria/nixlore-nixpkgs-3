From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk.iconCache: Disable by default
Date: Fri, 16 Nov 2018 23:03:50 +0000
Message-ID: <50453.c439555516@nixpkgs.nixlore.dev>
In-Reply-To: <50453@nixpkgs.nixlore.dev>
References: <50453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50453#issuecomment-439555516
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize this would happen with that PR! I think the issue comes from the usage of ```${pkgs.gtk3.out}/bin/gtk-update-icon-cache``` in the new gtk module and the old usage of ```$out/bin/gtk-update-icon-cache```. So previously you needed gtk3 to be in your systemPackages to generate modules. This is a bad thing to do - you cannot assume that you can execute systemPackages on your build system! But it has the advantage of not pulling in gtk3 when you don't want it. It should be noted that you won't get gtk3 in your outputs, though, this is just a build time dependency.

Thanks for tracking this down!  I think this PR is good as is, although it would be nice to have the module enabled when icons are expected to be in systemPackages though.
