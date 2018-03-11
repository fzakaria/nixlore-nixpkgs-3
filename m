From: "chyzwar" <chyzwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Sun, 11 Mar 2018 10:46:34 +0000
Message-ID: <36266.c372105753@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-372105753
X-GitHub-Login: chyzwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That you can use Nix/NixOS just fine for.

Lets say that I have default.nix for my project like this:
```nix
with import <nixpkgs> {};
stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  buildInputs = [
    python
    python27Packages.virtualenv
    python27Packages.pip
    go_1_4
    lua5_3
  ];
}
```
I clone my project to another computer and this woul fail with to start nix-shell.
```sh
error: undefined variable 'go_1_4' at /home/raziel/Test/default.nix:10:5
```
By thay way above example come from first page of google about shell-nix. https://ariya.io/2016/06/isolated-development-environment-using-nix

> What do you consider not to be reproducible with Nix/NixOS?

I cannot build my code with predictable versions of dependencies. I either need to manually copy closure from my local PC or fiddle with manually pinning and vendoring dependencies.

> Please read my previous comment (#36266 (comment)). When you have programs and dependencies, it is not just about the versions of whatever you're interested in, or the versions of the dependencies. It's also how they are built, as that can be version-dependent. There is a lot more to it than just specifying versions.

> Certain language-specific package managers "can" work with the concept of lock files, but that's because of assumptions made, e.g. a common build method. Typically this breaks as soon as the source in other languages needs to be considered.

That why I am saying that you should keep build recipes locked as well. Or even better keep build results forever. I understand that there are important considerations for a project like nix. As an outsider, I might not understand this but you need to create ROI for people to switch. People don't need another Arch with rolling updates with the fancy package manager.

For me personly I am looking for:
1. Replacement for the clusterfuck of shell scripts nodenv, rbenv, kerl and others.
2. An alternative to PPA hell. I don't want to have single apt upgrade destroying the system.
3. Predictable builds and quick and cross-platform developer environment.

As it seems now. Ubuntu snap is going right direction even if less mature than nix at the moment.
