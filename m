From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: Correct dependencies
Date: Tue, 19 Jul 2016 07:09:49 +0000
Message-ID: <17076.c233549716@nixpkgs.nixlore.dev>
In-Reply-To: <17076@nixpkgs.nixlore.dev>
References: <17076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17076#issuecomment-233549716
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. Thanks for reviewing! I guess I was too optimistic in thinking that building on my darwin machine should be enough testing. I guess I will have to try it inside a NixOS VM. :-/

Actually I'm a bit surprised that no OpenBlasConfig.cmake is available in the user-profile after a `nix-env -i openblasCompat`, which would remove the necessity of `FindOpenBlas.cmake`. This is provided by OpenBLAS already: https://github.com/xianyi/OpenBLAS/commit/fe7dcf98f3666388b75839c6b3e6656580dcd222
@fpletz: Do you know if this is expected behaviour of `nix` to not install `...Config.cmake` files?
I'm not sure why it worked on my machine then, but I suppose there was some leftover (brew) FindOpenBlas.cmake somewhere.

It seems to me there are a few options to resolve this:
- Investigate why OpenBLASConfig.cmake is not installed by `nix-env -i openblas`
- Add FindOpenBlas.cmake to the commit (I suppose this should not be necessary as none of the other openblas-dependees in nixpkgs needs it.)
- Bump cmake to version 3.6.0, as the built-in `FindBLAS` can now find openBLAS (=> mass-rebuild?)
