From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Thu, 10 Oct 2019 17:01:59 +0000
Message-ID: <70840.rc333633365@nixpkgs.nixlore.dev>
In-Reply-To: <70840.rc333272475@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev> <70840.rc333272475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r333633365
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +# , lz4
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aioinflux";
> +  version = "0.9.0";
> +
> +  disabled = !(pythonAtLeast "3.6");

no, for nixpkgs, the commits should make sense when you cherry-pick them to another branch. We should consolidate as many package changes into their related commits.

But, if you had one commit that fixed a build, and another that bumped it... then it might make sense to do 2 commits, but in this case as the first addition, it should all be rolled up into one.

to append changes to the last commit:
```
# do changes ...
git add pkgs/
git commit --amend --no-edit
git push <remote> <branch> --force
```
