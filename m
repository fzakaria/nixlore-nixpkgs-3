From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 10:52:48 +0000
Message-ID: <84117.rc412878622@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc411703390@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc411703390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r412878622
X-GitHub-Login: IvarWithoutBones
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

At the moment Animal Crossing support is [a tad weird](https://www.patreon.com/posts/36005316), that's not the fault of this. I've tested Super Mario Odyssey and various [example homebrew applications](https://github.com/switchbrew/switch-examples) and they all seem to work well. 

As for the hash issue, I'll do that. Your solution seems to be working perfectly. I had no idea it was broken, as it worked perfectly fine locally.

As for Vulkan i haven't tried getting it to work yet, but i think it needs some specific driver packages depending on the GPU vendor. Is that something we can include in this package?
