From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pure-prompt: init at 1.12.0
Date: Sat, 10 Aug 2019 09:00:27 +0000
Message-ID: <66427.rc312696478@nixpkgs.nixlore.dev>
In-Reply-To: <66427.patch.928fb53442ab@nixpkgs.nixlore.dev>
References: <66427@nixpkgs.nixlore.dev> <66427.patch.928fb53442ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66427#discussion_r312696478
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/pure-prompt/default.nix b/pkgs/shells/zsh/pure-prompt/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "pure-prompt-${version}";

Why did you name the package `pure-prompt`? The original project is simply called `pure`.
Also you can use `pname` instead of `name`, this will automatically append the version.

```suggestion
  pname = "pure";
```
