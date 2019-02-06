From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: install completions
Date: Wed, 06 Feb 2019 13:27:42 +0000
Message-ID: <55282.rc254268939@nixpkgs.nixlore.dev>
In-Reply-To: <55282.patch.38eb73784527@nixpkgs.nixlore.dev>
References: <55282@nixpkgs.nixlore.dev> <55282.patch.38eb73784527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55282#discussion_r254268939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -45,6 +45,12 @@ buildPythonApplication rec {
>      cp -r linux-package/{bin,share,lib} $out
>      wrapProgram "$out/bin/kitty" --prefix PATH : "$out/bin:${stdenv.lib.makeBinPath [ imagemagick xsel ]}"
>      runHook postInstall
> +
> +    # ZSH completions need to be invoked with `source`:
> +    # https://github.com/kovidgoyal/kitty/blob/8ceb941051b89b7c50850778634f0b6137aa5e6e/docs/index.rst#zsh
> +    mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}

nitpick:

```diff
- mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
+ mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d}
```
