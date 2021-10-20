From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ModuleBuild (a dependency of git) fails to cross-compile
Date: Wed, 20 Oct 2021 12:16:37 +0000
Message-ID: <66741.c947607657@nixpkgs.nixlore.dev>
In-Reply-To: <66741@nixpkgs.nixlore.dev>
References: <66741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-947607657
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, its basically the same thing as #115170 - the failing step

```
Checking prerequisites...
  test_requires:
    !  Couldn't find a $VERSION in prerequisite File::Temp
```

Is due to https://metacpan.org/release/LEONT/Module-Build-0.4231/source/Build.PL#L67 which doesn't really make sense for our purposes as `File::Temp` in our Perls are now way past 0.15:

```perl
  test_requires         => {
    'File::Temp'            => 0.15,    # tmpdir() + fixes
    'Test::More'            => 0.49,
```

```shell
$ nix-shell -p perl --run 'perl -MFile::Temp -E "say \$File::Temp::VERSION"'
0.2311
```

`postPatch` PR to follow shortly.
