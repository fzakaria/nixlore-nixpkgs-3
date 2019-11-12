From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps libvirtd fails since username can't be detected
Date: Tue, 12 Nov 2019 16:46:17 +0000
Message-ID: <71157.c552979536@nixpkgs.nixlore.dev>
In-Reply-To: <71157@nixpkgs.nixlore.dev>
References: <71157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71157#issuecomment-552979536
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting the commit fixes the issue. Building with `USER=root` added to `nixos/lib/make-disk-image.nix` in the `nix-store --load-db`... doesn't seem to work.
