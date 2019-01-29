From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Tue, 29 Jan 2019 15:05:00 +0000
Message-ID: <54813.rc251870953@nixpkgs.nixlore.dev>
In-Reply-To: <54813.rc251860902@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.rc251860902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r251870953
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1350,6 +1350,10 @@ in
>  
>    fd = callPackage ../tools/misc/fd { };
>  
> +  fdroidserver = callPackage ../development/tools/fdroidserver {
> +    pythonPackages = python3Packages;

Without this, Python 2 is chosen and docker-py complains because it doesn't run on 2.7.
