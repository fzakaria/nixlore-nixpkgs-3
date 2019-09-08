From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Sun, 08 Sep 2019 05:46:20 +0000
Message-ID: <68135.rc321992492@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#discussion_r321992492
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghq/default.nix b/pkgs/applications/version-management/git-and-tools/ghq/default.nix
> @@ -1,29 +1,31 @@
> [...]
>  
>    postInstall = ''
> -    install -m 444 -D ${src}/zsh/_ghq $bin/share/zsh/site-functions/_ghq
> +    install -m 444 -D ${src}/zsh/_ghq $out/share/zsh/site-functions/_ghq
>    '';
>  
> +  patches = [
> +    ./update-xerrors-dep.patch # remove once https://github.com/motemen/ghq/pull/193 is merged

```
(fetchpatch { 
  url = "https://github.com/motemen/ghq/commit/38ac89e60e60182b5870108f9753c9fe8d00e4a6.patch";
  sha256 = "....";
})
```
