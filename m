From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: fetch pffft from VCV Rack's dependency mirror
Date: Wed, 30 Dec 2026 07:22:35 +0000
Message-ID: <599728.rc5095400458@nixpkgs.nixlore.dev>
In-Reply-To: <599728.rc5090967371@nixpkgs.nixlore.dev>
References: <599728@nixpkgs.nixlore.dev> <599728.rc5090967371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599728#discussion_r5095400458
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
> @@ -76,10 +77,8 @@ let
> [...]
>      hash = "sha256-/QZFZuI5kSsEvSfMJlcqB1HiZ9Vcf3vqLqWIMEgxQK8=";
>    };
> -  pffft-source = fetchFromBitbucket {
> -    owner = "jpommier";
> -    repo = "pffft";
> -    rev = "74d7261be17cf659d5930d4830609406bd7553e3";
> +  pffft-source = fetchzip {
> +    url = "https://vcvrack.com/downloads/dep/pffft.zip";

OK, doing some research I believe Bitbucket must have deleted the repo from December 4 to December 14 based on this article:
[Bitbucket cleanup of free unused workspaces: what you need to know - Atlassian](https://community.atlassian.com/forums/discussion/3144063/bitbucket-cleanup-of-free-unused-workspaces-what-you-need-to-know)

Since it is restored now and builds I will close this PR and issue.
