From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added database from vim-awesome
Date: Sun, 28 Jul 2019 15:40:39 +0000
Message-ID: <61118.c515772859@nixpkgs.nixlore.dev>
In-Reply-To: <61118@nixpkgs.nixlore.dev>
References: <61118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61118#issuecomment-515772859
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, thank _you_. You guys have made linux so usable that 'it just works' and I don't even evangelize it anymore.

:)

> For next time, how do you handle two separate plugins with the same name? Same timokau/vim-p99 and srgom/vim-p99? Is it alright if I had them both in the file?

That is currently not supported by our automated vim-plugin update infrastructure (see `pkgs/misc/vim-plugins/update.py`). That script strips the owner and just generates a package for `p99`.

If you needed that, you could either add a package manually (see `pkgs/misc/vim-plugins/generated.nix`) and keep it up-to-date manually or improve the update script to allow aliasing.
