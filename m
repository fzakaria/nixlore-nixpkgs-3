From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Thu, 06 Nov 2014 11:32:04 +0000
Message-ID: <4855.c61966503@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-61966503
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU terminology:
- build: the system where the program is being built
- host: the system where the program is to be run
- target: the system the program will handle (as in gdb, binutils, ...)

Current nix terminology in setup.sh env vars:
- nativeBuildInputs: dependencies built for the system where we build $out
  (GNU build)
- buildInputs: dependencies cross-built for the system where $out will run
  (GNU host)
- things like GNU target don't involve dependencies, usually. So, not handled in
  any generic way. We can forget about it, but that may make us careful about
  using the word 'target'

nixpkgs expressions have "buildInputs", because that's the common when not
cross-building. Many expressions can be cross-built fine, by considering its
buildInputs as "GNU host". That's why I thought that converting all buildInputs
as "GNU host dependencies" allows cross-building with no changes to many nixpkgs
autotools-based packages.

So we have these nix var → env var correspondences:
- native:
  buildInputs → nativeBuildInputs
  nativeBuildInputs → nativeBuildInputs
- cross:
  buildInputs → buildInputs
  nativeBuildInputs → nativeBuildInputs

Another option, like what you want, would be to have these correspondences:
- native:
  buildInputs → buildInputs
  nativeBuildInputs → buildInputs
- cross:
  bulidInputs → hostBuildInputs
  nativeBuildInputs → buildInputs

This option, though, makes a weird crossing of names in case of cross building.
Do you prefer this? Do you see any other possibilities?

Regards,
Lluís.

On Thu, Nov 06, 2014 at 02:52:17AM -0800, Eelco Dolstra wrote:

> We currently have the confusing situation that the `buildInputs` attribute gets passed to the builder via the `nativeBuildInputs` environment variable:
>
> ```
> $ nix-shell '<nixpkgs>' -A pan
> [nix-shell:~]$ echo $buildInputs 
> 
> [nix-shell:~]$ echo $nativeBuildInputs 
> /nix/store/aprw7bdaydpxcv6j3wlr9bnr2s061gq6-pkg-config-0.23 /nix/store/75kv0ac0zn6sxypqh4anwwfdmm3bcw35-gtk+-2.24.24 ...
> ```
>
> (Pan declares a `buildInputs` attribute.)
>
> Also, "native" is somewhat ambiguous: native to the build machine, or native to the target machine? However the GNU terminology (`build` and `host`) is not really better.
>
> Maybe it would be better to always use `buildInputs` for the native (build machine) dependencies, and something like `targetBuildInputs` for the cross-built dependencies. Or not use `buildInputs` in setup.sh at all and use `nativeBuildInputs` and `targetBuildInputs` to prevent confusion.
>
> Ping @viric
>
> ---
>
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/4855
