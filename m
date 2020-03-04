From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Remove the requirement for dir-prefix from includes
Date: Wed, 04 Mar 2020 20:58:44 +0000
Message-ID: <57131.rc387930527@nixpkgs.nixlore.dev>
In-Reply-To: <57131.patch.022f990dd69d@nixpkgs.nixlore.dev>
References: <57131@nixpkgs.nixlore.dev> <57131.patch.022f990dd69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57131#discussion_r387930527
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -105,8 +105,14 @@ in
>          done
>        ''}
> 
> +      # Strip directory prefix from include files, but include a symlink to
> +      # support packages including just <node_version.h>
> +      mv $out/include/node/* $out/include/
> +      rmdir $out/include/node
> +      ln -s . $out/include/node

```suggestion
      ln -s $out/include $out/include/node
```
