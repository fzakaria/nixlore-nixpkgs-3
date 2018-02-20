From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 20 Feb 2018 17:09:04 +0000
Message-ID: <20649.c367047560@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-367047560
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @StefanKarpinski ! Does the garbage collector runs automatically/is it possible to prevent it trying to delete a read-only location (as the /nix/store)? Also, what about native dependencies? Will BinDeps.jl still be the way to go, or will they be declared in a .toml like julia ones? 

@FRidh if we just replace `~/.julia/packages/` to /nix/store/derivation during the install phase. If BinDeps will still be used, maybe a script that advice the `library_dependency` function might do the dirty work for us
