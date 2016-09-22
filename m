From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] C14 : init
Date: Thu, 22 Sep 2016 20:10:16 +0000
Message-ID: <18845.rc80125602@nixpkgs.nixlore.dev>
In-Reply-To: <18845.rc80117842@nixpkgs.nixlore.dev>
References: <18845@nixpkgs.nixlore.dev> <18845.rc80117842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18845#discussion_r80125602
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  name = "c14-cli-${version}";
> +  version = "20160909-${stdenv.lib.strings.substring 0 7 rev}";
> +  rev = "e7c7c3cb214fd06df63530a4e861210e7a0a1b6c";
> +
> +  goPackagePath = "github.com/online-net/c14-cli";
> +  subPackages = [ "cmd/c14" ];
> +  
> +  src = fetchgit {

I had watched networking/drive before. https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/drive/default.nix
