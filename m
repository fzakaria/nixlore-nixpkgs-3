From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Sun, 02 Jun 2019 22:19:14 +0000
Message-ID: <29661.c498070141@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-498070141
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm
Related to your latest proposal: Indeed the c++ headers are already found, but it's `stdlib.h` that cannot be found when including `<functional>` header. However I have to try `wrapProgram` with something about `libstdcxx5`.

Not related to your last proposal: In your file you have commented `propagatedBuildInputs` out. When re-using it, it makes the build stop on error because of `stdlib` no longer reachable. I feel really ill at ease with this behaviour. Again it's `stdlib` that cannot be seen anylonger.

It seems you have used the `wrapProgram` option so as to circumvent this issue.

Do you have any idea what could provoke this ? Using `glibc` `glibc.dev` in `propagateBuildInputs` seems to make `stdlib.h` no longer seen by c++ headers during `cling` building.

As there is a similarity between the two points, I try to understand that more clearly. Personnally I have no idea about that for the moment. At best, maybe it could be related to the version of `nixos.glibc`. Just a an assumption.

Furthermore, I have tried using `nixos.clang++` instead of `gcc` for building the whole thing. And then again there are some not so obvious conflicts in using `llvmPackages_x.libcxx` and `llvmPackages_x.libcxxabi` together with `glibc` while building `cling`. The `cstdlib` from `libcxx` is then no longer able to access the sheer C definitions of some functions, namely those encapsulated by `std` in `<cmath>`, for example. Which makes me assume about another conflict when using `nixos.glibc`. In my case I still use the `18.09` channel, with glibc 2-27 IIRC. I don't know which version of `glibc` is on `unstable` channel.
