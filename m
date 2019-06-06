From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glrnvim: init at 0.1.1
Date: Thu, 06 Jun 2019 22:42:39 +0000
Message-ID: <62785.rc291399012@nixpkgs.nixlore.dev>
In-Reply-To: <62785.patch.03804014a830@nixpkgs.nixlore.dev>
References: <62785@nixpkgs.nixlore.dev> <62785.patch.03804014a830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62785#discussion_r291399012
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/glrnvim/default.nix b/pkgs/applications/editors/neovim/glrnvim/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/glrnvim \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [alacritty neovim]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A GPU-accelerated neovim GUI";
> +    homepage = https://github.com/beeender/glrnvim;

```suggestion
    homepage = "https://github.com/beeender/glrnvim";
```
We're probably going to deprecate unquoted URL syntax once RFC 45 is approved.
