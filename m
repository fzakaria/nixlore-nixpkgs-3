From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 19:49:25 +0000
Message-ID: <84117.rc413275396@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc411703390@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc411703390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413275396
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

> I noticed the Yuzu team has some kind of exclusive emulator build for donators, do you know if all the features in these builds originate from github or do they have an entirely separate and private development branch?

This is their "Early Access" thing, its unfortunately not at all available for Linux. Patreons (their donators) get a token which they can put into the Windows-only installer, which allows them to download these builds from yuzu's private API. To comply with the GPL, this includes the source code which compiles fine on Linux about 60% of the time. Without a Windows VM its essentially not possible to use these builds. They do promise to always merge these features into `mainline`/`master` repos at some point, but that can take months.

> The way I test it is to change a single character of the hash and try to build, it will redownload the data and give you an error with a fresh hash.

Good to know, I'll keep that in mind.
