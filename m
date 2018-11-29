From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secrets: install manpage
Date: Thu, 29 Nov 2018 15:39:06 +0000
Message-ID: <51228.rc237537959@nixpkgs.nixlore.dev>
In-Reply-To: <51228.patch.7476972553dd@nixpkgs.nixlore.dev>
References: <51228@nixpkgs.nixlore.dev> <51228.patch.7476972553dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51228#discussion_r237537959
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix b/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix
> @@ -1,40 +1,32 @@
> [...]
>  
> -  meta = {
> -    description = "Prevents you from committing passwords and other sensitive information to a git repository";
> -    homepage = https://github.com/awslabs/git-secrets;
> -    license = stdenv.lib.licenses.asl20;
> -    platforms = stdenv.lib.platforms.all;
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;

```suggestion
```

This isn't done too widely, and I won't be able to visit the link when I'm reviewing packages :rofl:
