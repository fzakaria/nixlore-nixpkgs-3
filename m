From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Mon, 20 Apr 2020 21:26:32 +0000
Message-ID: <84117.rc411703390@nixpkgs.nixlore.dev>
In-Reply-To: <84117.r396824378@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.r396824378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r411703390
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

I'm getting an error with this sha256:
```
hash mismatch in fixed-output derivation '/nix/store/g3m9wqmhsp7ffvkldqkgc7fl57f92xxg-yuzu-mainline-20c42dc':
  wanted: sha256:0s6vnvbyshbrl1xxiwdrxc2jl75jyjlf4kidl88c7pwj3m2gcwss
  got:    sha256:0486nhpvl824ajksn496g0rfi9hismm8xzwdka5lplxrdmk961q2
```
