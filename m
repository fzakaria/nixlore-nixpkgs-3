From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Wed, 27 Mar 2019 15:05:16 +0000
Message-ID: <45463.c477198263@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-477198263
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gabysbrain in looking at this ticket again, I noticed that I forgot to respond to you. I spent a bit of time digging into it and it appears the issue is that `nix-shell` sets
```
TMP=/run/user/<uid>
TMPDIR=/run/user/<uid>
TEMP=/run/user/<uid>
TEMPDIR=/run/user/<uid>
```
which causes the compilation under Theano to use `/run/user/<uid>` as a place for temporary object files. This trips up the `badPath` checker script as it [only accepts the prefix `/tmp`](../master/pkgs/build-support/wrapper-common/utils.bash#L73) as a temporary directory.

A temporary workaround is to just unset these environment variables before running python or use the newer `nix run` instead `nix-shell` which doesn't set these environment variables
```
nix run '(with import <nixpkgs> { }; (python3.withPackages (p: [p.TheanoWithoutCuda])))'
```
A more longtime solution would be for either the `badPath` checker script to use `$TMP` instead of `/tmp` (especially as nix-shell is setting it and that is suppose to give you a valid building environment`) or, failing that, to have the Theano wrapper script unset these environment variables.
