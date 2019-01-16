From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: 8.191 -> 8.201; no longer depend on requireFile
Date: Wed, 16 Jan 2019 17:05:56 +0000
Message-ID: <54044.rc248369535@nixpkgs.nixlore.dev>
In-Reply-To: <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
References: <54044@nixpkgs.nixlore.dev> <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54044#discussion_r248369535
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
> @@ -36,24 +37,33 @@
> [...]
>      if installjce then
> -      requireFile {
> -        name = jceName;
> -        url = jceDownloadUrl;
> +      fetchurl {
> +        url = "http://download.oracle.com/otn-pub/java/jce/${productVersion}/${jceName}";
>          sha256 = sha256JCE;
> +        curlOpts = "-b oraclelicense=a"; # denote accepted license by setting magic cookie

I copied that from the https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=jdk and it works for me as it is. So I expect this to work for everyone.
