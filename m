From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfhack: init at 0.40.24-r3
Date: Tue, 22 Sep 2015 00:22:54 +0000
Message-ID: <9972.c142145337@nixpkgs.nixlore.dev>
In-Reply-To: <9972@nixpkgs.nixlore.dev>
References: <9972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9972#issuecomment-142145337
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dfhack needs to pull in submodules to compile.  I'm not sure how to specify that in `fetchFromGitHub`.

I tried `cmakeFlags` but I do not know how to override `-DCMAKE_INSTALL_PREFIX`.
I used `cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX=$prefix/dfhack" ]` but the result was:

```
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_NAME_DIR=/nix/store/w24fsnyzn2pf1y0mxm18v7xzc3ksh8fc-dfhack-0.40.24-r3/lib -DCMAKE_INSTALL_PREFIX=/nix/store/w24fsnyzn2pf1y0mxm18v7xzc3ksh8fc-dfhack- 0.40.24-r3 -DCMAKE_INSTALL_PREFIX=$prefix/dfhack
```

I would like files to be installed in `/nix/store/...-dfhack-0.40.24-r3/dfhack` instead, like:

```
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_NAME_DIR=/nix/store/w24fsnyzn2pf1y0mxm18v7xzc3ksh8fc-dfhack-0.40.24-r3/lib -DCMAKE_INSTALL_PREFIX=/nix/store/w24fsnyzn2pf1y0mxm18v7xzc3ksh8fc-dfhack-0.40.24-r3/dfhack
```
