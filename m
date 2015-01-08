From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run patchShebangs function also in patchPhase
Date: Thu, 08 Jan 2015 09:24:34 +0000
Message-ID: <5368.c69154731@nixpkgs.nixlore.dev>
In-Reply-To: <5368@nixpkgs.nixlore.dev>
References: <5368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5368#issuecomment-69154731
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not as trivial as I thought. This introduces more runtime dependencies that we saw before resulting into errors such as:

```
building path(s) ‘/nix/store/4adc4crfnm3bhrq3n1vr7rxz7dqmnlhw-stdenv’
output (‘/nix/store/4adc4crfnm3bhrq3n1vr7rxz7dqmnlhw-stdenv’) is not allowed to refer to path ‘/nix/store/9q76d0pr9k04rwn5nxh47w075m5fg9ld-bootstrap-tools’
note: keeping build directory ‘/tmp/nix-build-stdenv.drv-1’
cannot build derivation ‘/nix/store/ihlajjngzdqf9y4adw90ha7ilw438dar-nixpkgs-tarball-15.05pre1234.abcdef.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ihlajjngzdqf9y4adw90ha7ilw438dar-nixpkgs-tarball-15.05pre1234.abcdef.drv’ failed
```
