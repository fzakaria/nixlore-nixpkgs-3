From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our current (after-staging-merge) lacks CC environment variable for the gcc variety
Date: Fri, 08 Dec 2017 21:07:14 +0000
Message-ID: <4997.c350371908@nixpkgs.nixlore.dev>
In-Reply-To: <4997@nixpkgs.nixlore.dev>
References: <4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4997#issuecomment-350371908
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure:
<pre>
[~]$ nix-shell -p stdenv --pure --run "echo \$SHELL"
/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash
[~]$ nix-shell -p stdenv --pure --run "echo \$CC"

[~]$ nix-shell -p gccStdenv --pure --run "echo \$CC"

[~]$ nix-shell -p clangStdenv --pure --run "echo \$CC"

[~]$ nix-shell -p nix-info --run nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.11.15, channels(root): "nixpkgs-17.09.2253.559ebb7ed02, nixos-17.09.2253.559ebb7ed02, unstable-18.03pre121843.4e7deb7100b", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
[~]$
</pre>
