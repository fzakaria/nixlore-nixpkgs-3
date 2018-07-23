From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.lib.inNixShell giving false positives
Date: Mon, 23 Jul 2018 17:19:13 +0000
Message-ID: <9438.c407134643@nixpkgs.nixlore.dev>
In-Reply-To: <9438@nixpkgs.nixlore.dev>
References: <9438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9438#issuecomment-407134643
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48 and I have been discussing exactly this problem. In summary: we would like to use `lib.inNixShell` to tell whether the current expression is being evaluated by `nix-shell` (as opposed to `nix build`), but right now it (as advertised) only tells us that we're the child process of a `nix-shell`. 

One solution might be to have some sort of `lib.calledBy`, which specifies which `nix` tool is doing the calling.
