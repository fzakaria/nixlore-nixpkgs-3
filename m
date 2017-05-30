From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New coq head
Date: Tue, 30 May 2017 10:37:23 +0000
Message-ID: <26180.rc119065061@nixpkgs.nixlore.dev>
In-Reply-To: <26180.rc118841265@nixpkgs.nixlore.dev>
References: <26180@nixpkgs.nixlore.dev> <26180.rc118841265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26180#discussion_r119065061
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17793,7 +17793,9 @@ with pkgs;
>    coq_8_4 = coqPackages_8_4.coq;
>    coq_8_5 = coqPackages_8_5.coq;
>    coq_8_6 = coqPackages_8_6.coq;
> -  coq_HEAD = callPackage ../applications/science/logic/coq/HEAD.nix {};
> +  coq_HEAD = callPackage ../applications/science/logic/coq {
> +    version = "8.7pre-2017-05-28";

For the case of post June 15th, with the `8.7beta1` being added, yes, there will be `coq_8_7_beta`, but a new snapshot several commits after this tag still resides in `coq_HEAD` (which is the point of this PR).
For the in-between case, it is not enough to declare a version into a snapshot of a repo when the version hasn't been described in a git tag, only written in a roadmap / spoken unofficially.

e: s|June 15th/June 1st|June 15th| and s|`8.7beta1`/`8.7pre`|`8.7beta1`|  because I am not sure if there will be a `8.7pre` tag. Besides, the definition of pre-release encompasses the alpha, beta, and rc phase.
