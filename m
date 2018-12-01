From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secrets: install manpage
Date: Sat, 01 Dec 2018 03:45:56 +0000
Message-ID: <51228.rc238051003@nixpkgs.nixlore.dev>
In-Reply-To: <51228.patch.7476972553dd@nixpkgs.nixlore.dev>
References: <51228@nixpkgs.nixlore.dev> <51228.patch.7476972553dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51228#discussion_r238051003
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix b/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix
> @@ -1,40 +1,32 @@
> [...]
>  
>      wrapProgram $out/bin/git-secrets \
> -      --prefix PATH : "${lib.makeBinPath [ git ]}"
> -
> -    # TODO: see above note on rst2man.py
> -    # mkdir $out/share
> -    # cp -r man $out/share
> +      --prefix PATH : "${stdenv.lib.makeBinPath [ git gawk gnused ]}"

```suggestion
      --prefix PATH : "${stdenv.lib.makeBinPath [ git coreutils ]}"
```
This would be much simpler.
