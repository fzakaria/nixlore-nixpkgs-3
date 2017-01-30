From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siji: init at 2016-05-14
Date: Mon, 30 Jan 2017 10:26:41 +0000
Message-ID: <22283.rc98412217@nixpkgs.nixlore.dev>
In-Reply-To: <22283.rc98371361@nixpkgs.nixlore.dev>
References: <22283@nixpkgs.nixlore.dev> <22283.rc98371361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22283#discussion_r98412217
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/siji/default.nix b/pkgs/data/fonts/siji/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  name = "siji-${date}";
> +  date = "2016-05-14";
> +
> +  src = fetchgit {

There is no release-specific code. For any revision of siji, you can download a tarball using the link `https://github.com/stark/siji/archive/<rev>.tar.gz`.

Try:
```
rasen@ashmalko ~ % nix-prefetch-url https://github.com/stark/siji/archive/95369afac3e661cb6d3329ade5219992c88688c1.tar.gz                                                          
downloading ‘https://github.com/stark/siji/archive/95369afac3e661cb6d3329ade5219992c88688c1.tar.gz’... [0/0 KiB, 0.0 Ki [0/0 KiB, 0.0 KiB/s]
path is ‘/nix/store/1lmsk8y7mvlcvxq6rxxz2pnx6jjg01ad-95369afac3e661cb6d3329ade5219992c88688c1.tar.gz’
1pz73pl2ylbhdbikh2nrl39xfyc8am71rhqpzx8lr28slz025q8m
```
