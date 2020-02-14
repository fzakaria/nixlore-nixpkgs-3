From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-my-aws: add runtime dependencies
Date: Fri, 14 Feb 2020 14:55:30 +0000
Message-ID: <79752.c586322453@nixpkgs.nixlore.dev>
In-Reply-To: <79752@nixpkgs.nixlore.dev>
References: <79752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79752#issuecomment-586322453
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm. By placing those to `propagatedBuildInputs` you already declare that those must be runtime dependencies:
```
$ cat result/nix-support/propagated-build-inputs 
/nix/store/8hk4n13ab6x2bw9ccsfj4c04ks2z5jwl-awscli-1.16.266 /nix/store/r9ind70jisam7yj7bjgc9vm6d1rqgdjm-jq-1.6-dev /nix/store/bgpkj0876waccxc1vrxj76b9kvvv21hd-bash-interactive-4.4-p23-dev 
```
However `aws` isn't added to `profile/bin` after nix-env installation. I think that `bma` has to be wrapped and `PATH` must be adjusted to include `aws`, `jq` and so on.

As for `coreutils`, can you add a comment which commands are used there?

cc @vcunat as a more savant maintainer: is wrapping an executable with custom `PATH` a correct solution here?
