From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The developPackage function generates a different hash every time
Date: Thu, 12 Oct 2017 14:12:44 +0000
Message-ID: <30331.c336149839@nixpkgs.nixlore.dev>
In-Reply-To: <30331@nixpkgs.nixlore.dev>
References: <30331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30331#issuecomment-336149839
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be related to the `./result` symlink that `nix-build` leaves behind and `src` being set to `./.` which would cause the source to change every time `nix-build` is invoked? @mightybyte do you see rebuilds if you manually remove `./result` before re-running `nix-build` or run the builds with `nix-build --no-out-link`?
