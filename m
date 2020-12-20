From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mu editor
Date: Sun, 20 Dec 2020 00:00:34 +0000
Message-ID: <73975.c748541687@nixpkgs.nixlore.dev>
In-Reply-To: <73975@nixpkgs.nixlore.dev>
References: <73975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73975#issuecomment-748541687
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've rebased the [work so far](https://github.com/NixOS/nixpkgs/compare/master...david-sawatzke:64a43d4) and squashed related commits.
> Result: [master...das-g:mu-editor-init](https://github.com/NixOS/nixpkgs/compare/master...das-g:mu-editor-init) (currently [master...das-g:f4de32e](https://github.com/NixOS/nixpkgs/compare/master...das-g:f4de32e))

With this, `python3Packages.pgzero` fails to build with
```
builder for '/nix/store/ffa0q9j7b4jsaawvv46dd853n3dmf0af-python3.8-pgzero-1.2.post5.drv' failed with exit code 1; last 10 log lines:
  adding 'pgzero-1.2.dist-info/top_level.txt'
  adding 'pgzero-1.2.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./pgzero-1.2-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement pygame<2.0,>=1.9.2 (from pgzero)
  ERROR: No matching distribution found for pygame<2.0,>=1.9.2
[0 built (1 failed)]
error: build of '/nix/store/ffa0q9j7b4jsaawvv46dd853n3dmf0af-python3.8-pgzero-1.2.post5.drv' failed
```
I guess we have to either
- wait for lordmauve/pgzero#234 or
- switch to a non-released revision that includes lordmauve/pgzero#207 or
- patch what version of pygame pgzero expects and see whether that still works anyway
