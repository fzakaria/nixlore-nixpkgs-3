From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta priority is ignored
Date: Sat, 22 Apr 2017 23:36:38 +0000
Message-ID: <7425.c296408581@nixpkgs.nixlore.dev>
In-Reply-To: <7425@nixpkgs.nixlore.dev>
References: <7425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7425#issuecomment-296408581
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the most important point of this issue is documenting priorities somewhere, i.e. how they work and how to override them. So here follows my brain dump:
Priority is mentioned under http://nixos.org/nixpkgs/manual/#chap-meta, with a cop-out "See the Nix manual page for nix-env for details." nix-env isn't even used in NixOS though. [nix-env's](https://github.com/NixOS/nix/blob/215b70f51e5abd350c9b7db656aedac9d96d0046/src/nix-env/user-env.cc#L108) [build-env](https://github.com/NixOS/nix/blob/2e1493037b06eb97bf9e07693a974afadbf94386/corepkgs/buildenv.nix) is [replaced](https://github.com/NixOS/nixpkgs/blob/f0b634c7e838cdd65ac6f73933c99af3f38d0fa8/nixos/modules/config/system-path.nix#L124) by nixpkgs's much more capable [derivation](https://github.com/NixOS/nixpkgs/blob/3bff114d95da3c9f1d5a438c61cdc8b422676af3/pkgs/build-support/buildenv/default.nix). Despite the comment in nixpkgs's version to "merge this back to Nix's version", I don't think that will happen.
nix-env mentions priority under `--install`. This is the first mention in the Nix manual but seems like [its](https://github.com/NixOS/nix/blob/215b70f51e5abd350c9b7db656aedac9d96d0046/src/nix-env/nix-env.cc#L209) [own](https://github.com/NixOS/nix/blob/215b70f51e5abd350c9b7db656aedac9d96d0046/src/nix-env/nix-env.cc#L215) [code](https://github.com/NixOS/nix/blob/215b70f51e5abd350c9b7db656aedac9d96d0046/src/nix-env/nix-env.cc#L289), completely unrelated to other uses of meta.priority:
> If there are multiple derivations matching a name in args that have the same name (e.g., gcc-3.3.6 and gcc-4.1.1), then the derivation with the highest priority is used. A derivation can define a priority by declaring the meta.priority attribute. This attribute should be a number, with a higher value denoting a lower priority. The default priority is 0. If there are multiple matching derivations with the same priority, then the derivation with the highest version will be installed.

There's better documentation in `--set-flag` and the release notes.
> priority can be changed to resolve filename clashes. The user environment build script uses the meta.priority attribute of derivations to resolve filename collisions between packages. Lower priority values denote a higher priority. For instance, the GCC wrapper package and the Binutils package in Nixpkgs both have a file bin/ld, so previously if you tried to install both you would get a collision. Now, on the other hand, the GCC wrapper declares a higher priority than Binutils, so the former’s bin/ld is symlinked in the user environment.
> nix-env now uses the meta.priority attribute of derivations to resolve filename collisions between packages. Lower priority values denote a higher priority. For instance, the GCC wrapper package and the Binutils package in Nixpkgs both have a file bin/ld, so previously if you tried to install both you would get a collision. Now, on the other hand, the GCC wrapper declares a higher priority than Binutils, so the former’s bin/ld is symlinked in the user environment.

There's already some documentation in nixpkgs on buildEnv, mixed in with Python:
http://nixos.org/nixpkgs/manual/#python.buildenv-function
Steam uses buildFHSUserEnv, which in turn [uses](https://github.com/NixOS/nixpkgs/blob/2090aa4f65e860567af03cb3b7aa042df7168ead/pkgs/build-support/build-fhs-userenv/env.nix#L115) buildEnv, which is relevant as well:
http://nixos.org/nixpkgs/manual/#sec-steam-nix
http://sandervanderburg.blogspot.nl/2013/09/composing-fhs-compatible-chroot.html
> It invokes buildEnv {} to compose a so-called "/usr user environment". In this user environment, we synthesize the contents of all our specified packages into a single Nix profile. This profile contains all static parts of all packages and is supposed to simulate both the /usr directory as well as the static folders in the root folder of the chroot environment, such as /bin and /lib.

The actual algorithm is pretty simple, [default priority 5](https://github.com/NixOS/nixpkgs/blob/3bff114d95da3c9f1d5a438c61cdc8b422676af3/pkgs/build-support/buildenv/default.nix#L62), [lower values win](https://github.com/NixOS/nixpkgs/blob/3bff114d95da3c9f1d5a438c61cdc8b422676af3/pkgs/build-support/buildenv/builder.pl#L98).

[addMetaAttrs](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/lib/meta.nix#L16) and its friends lowPrio/hiPrio doesn't use overrideAttrs, I'm not sure if they should.
