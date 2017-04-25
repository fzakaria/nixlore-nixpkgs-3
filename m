From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Tue, 25 Apr 2017 09:47:43 +0000
Message-ID: <25057.c296978332@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296978332
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/nixops/manual/#chap-hacking

On Tue, Apr 25, 2017 at 11:33 AM, Erik Van Kelst <notifications@github.com>
wrote:

> Hi All,
>
> I've been trying really hard to get my version of Nixops in my local nixos
> machine running, but I'm failing miserably. Everything I try results in
> failures, wrong packages being downloaded and what more, sigh
>
> Even when I try this (from the manual):
>
> file: *my-nixops.nix*
>
> with import <nixpkgs> {}; # bring all of Nixpkgs into scope
>
> stdenv.mkDerivation rec {
>   name = "nixops";
>   src = fetchurl {
>     url = "https://github.com/4levels/nixops/archive/master.tar.gz";
>     sha256 = "02p19r970dg3xyskicml5v2vps2r5mms2s8sv596ij3g33ym7jhc";
>   };
> }
>
> Then this fails:
>
> $ nix-build my-nixops.nix`
> these derivations will be built:
>   /nix/store/7am2z9w20b0ryp751sb8nziy8y8lzk38-master.tar.gz.drv
>   /nix/store/17vnz9and9qii2rkqbm8vdlf3ysxlhkq-nixops.drv
> building path(s) ‘/nix/store/jibakjw535nxgqwz2krcik8xfyvh5ky0-master.tar.gz’
>
> trying https://github.com/4levels/nixops/archive/master.tar.gz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100   122    0   122    0     0    198      0 --:--:-- --:--:-- --:--:--   198
> 100  268k  100  268k    0     0   102k      0  0:00:02  0:00:02 --:--:--  220k
> building path(s) ‘/nix/store/kwdfrr02pzyyvkaxmx6a6gfsdd5x14g1-nixops’
> unpacking sources
> unpacking source archive /nix/store/jibakjw535nxgqwz2krcik8xfyvh5ky0-master.tar.gz
> source root is nixops-master
> setting SOURCE_DATE_EPOCH to timestamp 1493112297 of file nixops-master/tests/unit/test_split_openssh_args.py
> warning: file nixops-master/tests/unit/test_split_openssh_args.py may be generated; SOURCE_DATE_EPOCH may be non-deterministic
> patching sources
> configuring
> no configure script, doing nothing
> building
> no Makefile, doing nothing
> installing
> install flags: install
> make: *** No rule to make target 'install'.  Stop.
>
> The documentation in the Nixops readme seems very outdated as well: eg,
> the installation instructions link leads to a 404 and the Google groups
> seems very dead.
>
> Hope someone can help, I'm really close to solving this issue!
>
> As a sidenote: isn't it a good change to have the nixops-keys script
> always use a file based process as suggested by @dezgeg
> <https://github.com/dezgeg>? If this change would make it in the official
> repo, I wouldn't even have to go through this struggle..
>
> Kind regards,
>
> Erik aka 4levels
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296974048>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAHtg1GuwOcaU69C5ZTAnaSZcJ6E8y1iks5rzb3kgaJpZM4NCq-N>
> .
>
