From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New coq head
Date: Mon, 29 May 2017 09:17:25 +0000
Message-ID: <26180.rc118897942@nixpkgs.nixlore.dev>
In-Reply-To: <26180.rc118841265@nixpkgs.nixlore.dev>
References: <26180@nixpkgs.nixlore.dev> <26180.rc118841265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26180#discussion_r118897942
X-GitHub-Login: Zimmi48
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

@rht This point is especially important given that the `coq-version` attribute is obtained by taking the first part of the `version` attribute. Given that there are several breaking changes between 8.6 and this version, one cannot reasonably claim that the `coq-version` of this snapshot is 8.6.
