From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Sat, 29 May 2021 10:42:41 +0000
Message-ID: <86967.rc641922522@nixpkgs.nixlore.dev>
In-Reply-To: <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r641922522
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -14,8 +14,20 @@ rec {
>    fsNeededForBoot = fs: fs.neededForBoot || elem fs.mountPoint pathsNeededForBoot;
>  
>    # Check whenever `b` depends on `a` as a fileSystem

Can you add a comment on why we normalise?
