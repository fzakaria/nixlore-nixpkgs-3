From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: 8.191 -> 8.201; no longer depend on requireFile
Date: Wed, 16 Jan 2019 12:40:11 +0000
Message-ID: <54044.rc248265097@nixpkgs.nixlore.dev>
In-Reply-To: <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
References: <54044@nixpkgs.nixlore.dev> <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54044#discussion_r248265097
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
> @@ -36,24 +37,33 @@
>  
>  assert swingSupport -> xorg != null;
>  
> +if !licenseAccepted then throw ''
> +    You must accept the Oracle Binary Code License Agreement for Java SE at
> +    https://www.oracle.com/technetwork/java/javase/terms/license/index.html
> +    by setting nixpkgs config option 'oraclejdk.accept_license = true;'

```suggestion
    by adding `oraclejdk.accept_license = true;` to your `.nix/config.nix`.
```
