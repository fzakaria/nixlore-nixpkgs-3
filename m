From: "JonathanILevi" <JonathanILevi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMD (DRuntime & Phobos) as lib
Date: Tue, 05 Nov 2019 18:20:31 +0000
Message-ID: <72604.c549952154@nixpkgs.nixlore.dev>
In-Reply-To: <72604@nixpkgs.nixlore.dev>
References: <72604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72604#issuecomment-549952154
X-GitHub-Login: JonathanILevi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not thinking about release building currently.  I don't know whether dynamic linking or static linking makes more sense.  I am not actually even sure which I am doing now.

Here is a minimal example.  https://bitbucket.org/JonathanILevi/nix-d-link/src/master/

There is a shell.nix which is a modified version of the generated one (which tried to include `druntime` and `phobos2` packages).
Once in a pure nix-shell (`nix-shell --pure`):  If you run `run-syslib.sh` it will crash because it was unable to find libs.  If you run `run-locallib.sh` it works by using local lib files which I extracted from my arch rig.

@ThomasMader
