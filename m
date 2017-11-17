From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: quote variables
Date: Fri, 17 Nov 2017 09:47:55 +0000
Message-ID: <31497.c345195640@nixpkgs.nixlore.dev>
In-Reply-To: <31497@nixpkgs.nixlore.dev>
References: <31497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31497#issuecomment-345195640
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I missed some failures… This is causing a bit of trouble in `staging` in cases such as [`--set CC "$""{CC:-$CC""}"`](https://github.com/NixOS/nixpkgs/blob/fa2bf1bf200218de2a894088c5a143c961663650/pkgs/development/compilers/dmd/default.nix#L155) and [`--set RETROFE_PATH "\${RETROFE_PATH:-\$PWD}"`](https://github.com/NixOS/nixpkgs/blob/fa2bf1bf200218de2a894088c5a143c961663650/pkgs/misc/emulators/retrofe/default.nix#L68). I'm going to introduce `--set-default` for the first kind of usage (set to a constant unless already set) and `--set-eval` for the latter (set to an arbitrary expression).
/cc @vcunat
