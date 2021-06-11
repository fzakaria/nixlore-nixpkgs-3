From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't figure out why nix does not try to fetch from hydra
Date: Fri, 11 Jun 2021 16:34:53 +0000
Message-ID: <54589.c859703448@nixpkgs.nixlore.dev>
In-Reply-To: <54589@nixpkgs.nixlore.dev>
References: <54589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54589#issuecomment-859703448
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@netixx you can force unset the overlay with `nixpkgs.overlays = lib.mkForce []`, although `environment.noXlibs = false` is a more reliable solution because it won't cause unexpected interactions between the rest of that module and the lack of an overlay.
Ideally we'd build this overlay on hydra, which was already requested here https://github.com/NixOS/nixpkgs/issues/29135#issuecomment-859685945

I believe this covers your issue. If I missed something, let me know or create a new issue (it's good to keep issues focused)
