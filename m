From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative management of user environments and config files
Date: Mon, 18 Aug 2014 13:10:31 +0000
Message-ID: <1750.c52489331@nixpkgs.nixlore.dev>
In-Reply-To: <1750@nixpkgs.nixlore.dev>
References: <1750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1750#issuecomment-52489331
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm so right now, NixOS differs from NixPkgs in that NixPkgs only provides compiled packages and NixOS provides "modules" which create configuration files for those packages.
If you're using Nix on Debian, you're using NixPkgs. The set of installed packages is determined by what is under `/nix/var/nix/profiles/per-user/kamilchm/default`, and it is influenced by your `.nixpkgs/config.nix` if you have it.
If you want to copy your environment to a fresh NixOS install, you need to copy the entire closure, either via ssh with `nix-copy-closure` or manually by transferring the result of `nix-store --query --requisites ~/.nix-profile`.
Easiest is of course to simply use the same nix store.
