From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Fri, 19 Jan 2018 16:47:22 +0000
Message-ID: <33813.c359023368@nixpkgs.nixlore.dev>
In-Reply-To: <33813@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#issuecomment-359023368
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto that would be something like
```sh
$ nix-build -A neovim --arg 'localSystem' 'let lib = (import <nixpkgs/lib>); in lib.recursiveUpdate (lib.systems.elaborate { system = builtins.currentSystem; }) { platform.kernelArch = "arm"; }' '<nixpkgs>' --show-trace
```
But *don't* do something that drastic. You should only change the local system like that for a refinement of the build platform, e.g. building an ivybridge-specific kernel rather than generic x86_64. For x86_64 -> arm, you are unavoidably cross compiling and should use `crossSystem` normal.
