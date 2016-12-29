From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Thu, 29 Dec 2016 13:11:33 +0000
Message-ID: <21495.c269628344@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-269628344
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, the current `intero` situation on NixOS is extremely fiddly:
1. `melpaPackages.intero` commit must correspond with `haskellPackages.intero`, otherwise things break
2.  recent `stack` requires `nix: enable: true` in `~/.stack/config.yaml`
3. `stack` (with nix support enabled) requires `nix-shell` in `$PATH`, which is unavailable inside `nix-shell --pure` environments -- unless `nix` is specifically added into the `shell.nix` recipe
4. when `stack` is run from inside `nix-shell --pure`, it tries to access `/var/nix/db`: ```error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied```  ..unless it is provided with `NIX_REMOTE=daemon`
5. ..in which case, basically, #21494
