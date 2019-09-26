From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: Add sandboxProfile
Date: Thu, 26 Sep 2019 21:42:29 +0000
Message-ID: <69576.rc328839187@nixpkgs.nixlore.dev>
In-Reply-To: <69576.patch.cf6fd918046f@nixpkgs.nixlore.dev>
References: <69576@nixpkgs.nixlore.dev> <69576.patch.cf6fd918046f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69576#discussion_r328839187
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -133,6 +133,9 @@ stdenv.mkDerivation {
>      find $out/share/man \( -name eVim.1 -or -name xxd.1 \) -delete
>    '';
>  
> +  # We rely on the user's Xcode install to build
> +  __noChroot = true;

I personally don't like the idea of using `__noChroot` inside of nixpkgs. Have you tried to add the required paths like "/usr/bin/ibtool" to `impureHostDeps` instead? That would continue to avoid purity issues with eg. homebrew packages as well as non-obvious sandbox holes.

```nix
macvim.overrideAttrs (drv: {
  patches = [ ./upload-ssh-keys.patch ];
})
```
