From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: 5.0.2 -> 5.1.1
Date: Mon, 28 Oct 2019 08:23:45 +0000
Message-ID: <72120.rc339440860@nixpkgs.nixlore.dev>
In-Reply-To: <72120.rc339369956@nixpkgs.nixlore.dev>
References: <72120@nixpkgs.nixlore.dev> <72120.rc339369956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72120#discussion_r339440860
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -33,66 +33,73 @@
> [...]
>  
> -  tag = "refs/tags/swift-${version}";
>    fetch = { repo, sha256, fetchSubmodules ? false }:
>      fetchFromGitHub {
>        owner = "apple";
>        inherit repo sha256 fetchSubmodules;
> -      rev = tag;
> +      rev = "refs/tags/swift-${version}-RELEASE";

Thanks for catching this. I updated my branch with this change.
