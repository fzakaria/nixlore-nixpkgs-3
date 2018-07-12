From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tig: add zsh completion
Date: Thu, 12 Jul 2018 11:22:03 +0000
Message-ID: <43402.rc201999269@nixpkgs.nixlore.dev>
In-Reply-To: <43402.patch.bc0505363199@nixpkgs.nixlore.dev>
References: <43402@nixpkgs.nixlore.dev> <43402.patch.bc0505363199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43402#discussion_r201999269
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/tig/default.nix b/pkgs/applications/version-management/git-and-tools/tig/default.nix
> @@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
>      make install-doc
>      mkdir -p $out/etc/bash_completion.d/
>      cp contrib/tig-completion.bash $out/etc/bash_completion.d/
> +    mkdir -p $out/share/zsh/site-functions
> +    cp contrib/tig-completion.zsh $out/share/zsh/site-functions/

Reading the comment in the file it should be named `_tig`:

```
install -D  contrib/tig-completion.zsh $out/share/zsh/site-functions/_tig
```

mkdir is also not needed in this case.
