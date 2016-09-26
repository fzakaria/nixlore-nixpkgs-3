From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: split out dnsutils & host binaries
Date: Mon, 26 Sep 2016 09:38:38 +0000
Message-ID: <18903.rc80439146@nixpkgs.nixlore.dev>
In-Reply-To: <18903.rc80433315@nixpkgs.nixlore.dev>
References: <18903@nixpkgs.nixlore.dev> <18903.rc80433315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18903#discussion_r80439146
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

`host` was historically and is still a separate package in most Linux distributions. I chose to go with the Debian naming where `bind9` also provides the `dnsutils` and `host` binary packages: https://packages.qa.debian.org/b/bind9.html. Just noticed, though, that `dnsutils` actually depends on `host`.

Not sure about this, we can do it either way in my opinion.
