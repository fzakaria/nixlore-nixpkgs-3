From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages.systemFileio does not build on OS X 10.9
Date: Mon, 11 Aug 2014 18:10:15 +0000
Message-ID: <3540.c51817875@nixpkgs.nixlore.dev>
In-Reply-To: <3540@nixpkgs.nixlore.dev>
References: <3540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3540#issuecomment-51817875
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run that build locally by executing the command 

```
$ nix-build -o /tmp/haskell ~/src/nixpkgs -A haskellPackages.systemFileio 
```

where `~/src/nixpkgs` refers to the path of your local Git check-out of the Nixpkgs repository. If you don't have one of those, then 

```
$ nix-env -p /tmp/haskell -iA haskellPackages.systemFileio 
```

might also work, but I'm not sure about the exact path to the `systemFileio` attribute on your system in this case. Running

```
$ nix-env -qaP \* | grep system-fileio
```

should give you the correct attribute path.
