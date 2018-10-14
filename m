From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: 1.0.0 -> 1.0.1
Date: Sun, 14 Oct 2018 20:05:08 +0000
Message-ID: <48191.c429657880@nixpkgs.nixlore.dev>
In-Reply-To: <48191@nixpkgs.nixlore.dev>
References: <48191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48191#issuecomment-429657880
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it currently stands, there needs to be a lot of manual tweaking to get Julia work on Nixos. For instance, lots of .jl packages depend on Arpack.jl which in turned depend on libarpack. The .so bundled upstream doesn't work on nixos, so one needs to copy the libarpack.so's from nix store manually into the package's directory.
