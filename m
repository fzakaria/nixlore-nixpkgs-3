From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New coq head
Date: Tue, 30 May 2017 11:30:03 +0000
Message-ID: <26180.rc119073744@nixpkgs.nixlore.dev>
In-Reply-To: <26180.rc118841265@nixpkgs.nixlore.dev>
References: <26180@nixpkgs.nixlore.dev> <26180.rc118841265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26180#discussion_r119073744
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

I think citing a version number from a roadmap/mailing-list sounds too manual work, since this has to be parsed by humans rather than having a machine to read a git tag. Package updating is something that is meant to be automated away, and shouldn't be a CAPTCHA/Turing test.
