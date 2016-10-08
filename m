From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: split out dnsutils & host binaries
Date: Sat, 08 Oct 2016 14:01:10 +0000
Message-ID: <18903.rc82502935@nixpkgs.nixlore.dev>
In-Reply-To: <18903.rc80433315@nixpkgs.nixlore.dev>
References: <18903@nixpkgs.nixlore.dev> <18903.rc80433315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18903#discussion_r82502935
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2062,7 +2062,7 @@ in
>  
>    horst = callPackage ../tools/networking/horst { };
>  
> -  host = callPackage ../tools/networking/host { };
> +  host = bind.host;

Added a symlink to host in dnsutils.
