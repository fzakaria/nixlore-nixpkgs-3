From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 19:40:27 +0000
Message-ID: <84117.rc413269193@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc411703390@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc411703390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413269193
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "yuzu-mainline";
> +  version = "unstable-2020-04-13";
> +
> +  src = fetchgit {
> +    url = "https://github.com/yuzu-emu/yuzu-mainline";
> +    rev = "20c42dc9ea8bdc208d9d274350af2ff347876c76";
> +    sha256 = "0s6vnvbyshbrl1xxiwdrxc2jl75jyjlf4kidl88c7pwj3m2gcwss";

> At the moment Animal Crossing support is a tad weird, that's not the fault of this. 

I noticed the Yuzu team has some kind of exclusive emulator build for donators, do you know if all the features in these builds originate from github or do they have an entirely separate and private development branch?

> As for the hash issue, I'll do that. Your solution seems to be working perfectly. I had no idea it was broken, as it worked perfectly fine locally.

You wouldn't have any idea, because every time you rebuild using the same package and hash you're just getting the data from your local nix store.

The way I test it is to change a single character of the hash and try to build, it will redownload the data and give you an error with a fresh hash.

> As for Vulkan i haven't tried getting it to work yet, but i think it needs some specific driver packages depending on the GPU vendor. Is that something we can include in this package?

I'm not sure yet, more investigation is needed.
