From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reproduce a Hydra build
Date: Thu, 21 Apr 2016 12:58:32 +0000
Message-ID: <14866.c212905805@nixpkgs.nixlore.dev>
In-Reply-To: <14866@nixpkgs.nixlore.dev>
References: <14866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14866#issuecomment-212905805
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Hydra logs:

```
-- Performing Test found_stdexpstringview - Failed
-- Configuring done
WARNING: Target "clang" has EXCLUDE_FROM_ALL set and will not be built by default but an install rule has been provided for it.  CMake does not define behavior for this case.
WARNING: Target "clang-format" has EXCLUDE_FROM_ALL set and will not be built by default but an install rule has been provided for it.  CMake does not define behavior for this case.
-- Generating done
-- Build files have been written to: /tmp/nix-build-root-6.04.16.drv-0/root-6.04.16/build
```

From local builds:

```
-- Performing Test found_stdexpstringview - Failed
Running /tmp/nix-build-root-6.04.16.drv-1/root-6.04.16/build/unix/compiledata.sh
Making include/compiledata.h
-- Configuring done
WARNING: Target "clang" has EXCLUDE_FROM_ALL set and will not be built by default but an install rule has been provided for it.  CMake does not define behavior for this case.
WARNING: Target "clang-format" has EXCLUDE_FROM_ALL set and will not be built by default but an install rule has been provided for it.  CMake does not define behavior for this case.
-- Generating done
-- Build files have been written to: /tmp/nix-build-root-6.04.16.drv-1/root-6.04.16/build
```

"Running ..." and "Making ..." are output of the shell script.
