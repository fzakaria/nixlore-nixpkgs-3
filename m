From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: package binary tools
Date: Wed, 18 Apr 2018 17:56:47 +0000
Message-ID: <38998.rc182516225@nixpkgs.nixlore.dev>
In-Reply-To: <38998.rc181694269@nixpkgs.nixlore.dev>
References: <38998@nixpkgs.nixlore.dev> <38998.rc181694269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38998#discussion_r182516225
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv
> +{ stdenv, lib

I'd wager that `stdenv.lib` vastly  outnumbers passing `lib` separately (for package expressions). I'm unaware of any arguments beyond uniformity.

Whether it makes sense for `stdenv` to provide `lib` is debatable I suppose, but it *does* & is widely relied upon, so to me it makes more sense to just stick with convention for convention's sake.
