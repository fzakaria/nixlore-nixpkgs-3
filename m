From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcs: fix darwin build
Date: Sat, 20 Apr 2019 08:49:54 +0000
Message-ID: <59702.c485071411@nixpkgs.nixlore.dev>
In-Reply-To: <59702@nixpkgs.nixlore.dev>
References: <59702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59702#issuecomment-485071411
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found reason the tests fail: there's an observable difference in the build environment.

The difference can be seen with
```
nix-build --expr 'with (import ./. {}); runCommand "test-getlogin" {} 
    "${ruby}/bin/ruby -r etc -e \"puts Etc.getlogin\" "'
```

Where rcs tests pass, this returns `nixbld1`, and where rcs tests fail, this returns `root`. I don't know the cause of the difference.

The test failure is a result of two different methods of determining the username. In rcs, it looks at, in order, `$LOGNAME`, `$USER`, `getlogin`, `getpwnam(ruid())`. The test scripts look at, in order, `id -un`, `whoami`, `$LOGNAME` and `$USER`. In the build environments I inspected, `LOGNAME` and `USER` are unset. Ultimately `rcs` binaries use `getlogin`, and the test driver uses `id -un`. When it comes to testing expectations, the file is expected to be locked by the current user "nixbld1", but instead is locked by "root". We can make `rcs` build by setting `USER` to the result of `id -un`.

This exact situation appears to have been observed in 2014: https://lists.gnu.org/archive/html/hydra-users/2014-12/msg00002.html
