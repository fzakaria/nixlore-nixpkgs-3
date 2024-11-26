From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing commands: gcov, gcc-ar, gcc-ranlib and others
Date: Tue, 26 Nov 2024 18:04:51 +0000
Message-ID: <86272.c2501611921@nixpkgs.nixlore.dev>
In-Reply-To: <86272@nixpkgs.nixlore.dev>
References: <86272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86272#issuecomment-2501611921
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone asked me how to have `gcov` in their PATH (i.e. `environment.systemPackages`) while also being able to use `g++`.  Sharing this workaround based on the package priorities mentioned above. 

```nix
environment.systemPackages = with pkgs; [
    # doesn't include gcov..
    gcc # by default, has a priority of 5 (lower number is better)
    # gcc.cc includes gcov, but also messes up the gcc installation
    # set a lower priority for gcc.cc (higher number means lower priority)
    (gcc.cc // { meta.priority = 10; })
    ...
];

```

The same can probably be done in an overlay or package overwrite, though I didn't attempt that.
