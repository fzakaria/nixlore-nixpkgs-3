From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DEs probably shouldn't link `/share`
Date: Tue, 04 Dec 2018 18:49:05 +0000
Message-ID: <47173.c444212941@nixpkgs.nixlore.dev>
In-Reply-To: <47173@nixpkgs.nixlore.dev>
References: <47173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47173#issuecomment-444212941
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've become much more ambivalent about this. Wanting additional directories in `/share` is something that you want when you install a program that needs them. At the moment, every such program needs to have its own nixos module.

Given that `/share` is basically a bin of implicit system dependencies, maybe we should just link the whole thing by default. This is basically what we do for user profiles in `nix-env`, and I've never heard anyone complain.
