From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Tue, 13 Aug 2019 18:20:20 +0000
Message-ID: <65724.c520949451@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-520949451
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you may want to try:
`[ "bin" "out" "dev" "lib" ]`
as the first output is what gets defaulted when people call the derivation.

also, the build will fail if nothing gets put on a given path, which is why bin fails, there's not executable being moved there, so it's empty, and fails.

if the build is having trouble placing something, then i would suggest doing:
```
postInstall = ''
  install -Dm755 path/to/built/binary -t $bin/bin
'';
```

The easier option would be to remove the bin output altogether, although less "correct", it would probably fix a lot of your issues. `[ "out" "dev" "lib" ]`

The benefits will probably be marginal at that point though, because the executables in out will most likely need the lib closure (which is typically the largest). The dev closure will probably just have headers, pkgconfig info, a may a few other things, so it will be significantly smaller, but not significant in practice.
