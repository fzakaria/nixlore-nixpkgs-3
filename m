From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A way to clean up unnecessary generations as a part of nixos-rebuild should be provided
Date: Thu, 08 Aug 2024 21:18:26 +0000
Message-ID: <26333.c2276667398@nixpkgs.nixlore.dev>
In-Reply-To: <26333@nixpkgs.nixlore.dev>
References: <26333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26333#issuecomment-2276667398
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to this, although it can partially introduce maintenance burden since `nixos-rebuild` needs to have this functionality, I think it's an overall very useful thing to have. Sure, running `nix-collect-garbage -d` is fairly easy, but it's not obvious that `/boot` will stay full **until** you re-run `/run/current-system/activate switch` to force the perl script to clean it up.
