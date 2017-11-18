From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh: Create package zsh-powerlevel9k
Date: Sat, 18 Nov 2017 20:01:57 +0000
Message-ID: <31795.rc151845741@nixpkgs.nixlore.dev>
In-Reply-To: <31795.patch.fbeadbc55753@nixpkgs.nixlore.dev>
References: <31795@nixpkgs.nixlore.dev> <31795.patch.fbeadbc55753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31795#discussion_r151845741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh-powerlevel9k/default.nix b/pkgs/shells/zsh-powerlevel9k/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, zsh }:
> +
> +# To make use of this derivation, use
> +# `programs.zsh.promptInit = "source ${pkgs.zsh-powerlevel9k}/share/zsh-powerlevel9k/powerlevel9k.zsh-theme";`
> +
> +stdenv.mkDerivation rec {
> +  name = "powerlevel9k-${version}";
> +  version = "master";

We use the following scheme for projects without releases:

```diff
- version = "master";
+ version = "2017-11-10";
```
