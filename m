From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Tue, 21 Apr 2020 00:41:48 +0000
Message-ID: <84117.rc411786458@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc411703390@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc411703390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r411786458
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

Oh, duh. The previous attempt at packaging this application had the same problem: https://github.com/NixOS/nixpkgs/pull/58312
