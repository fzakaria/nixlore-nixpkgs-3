From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: fix modules
Date: Sat, 03 Feb 2018 18:19:23 +0000
Message-ID: <33069.c362842078@nixpkgs.nixlore.dev>
In-Reply-To: <33069@nixpkgs.nixlore.dev>
References: <33069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33069#issuecomment-362842078
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpickering I'm not sure what you mean, the above commit seems unrelated to this. But lightyear and other idris libraries are broken in current master and need this PR to be fixed. Build output below:
```
└──> git show-ref HEAD
cff5eec3825f6158f8296eb194c2b1d53d36cad8 refs/remotes/origin/HEAD
└──> nix-shell -f . --attr idrisPackages.lightyear
error: attribute ‘platforms’ missing, at /home/ssdd/dev/nixpkgs/pkgs/development/idris-modules/lightyear.nix:25:11
(use ‘--show-trace’ to show detailed location information)
```
