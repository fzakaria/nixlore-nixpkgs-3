From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_zsh-powerlevel10k:_1.0_=E2=86=92_1.2.0?=
Date: Wed, 26 Feb 2020 20:21:41 +0000
Message-ID: <81140.rc384742816@nixpkgs.nixlore.dev>
In-Reply-To: <81140.patch.e9834efebca3@nixpkgs.nixlore.dev>
References: <81140@nixpkgs.nixlore.dev> <81140.patch.e9834efebca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81140#discussion_r384742816
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-powerlevel10k/default.nix b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
> @@ -5,12 +5,12 @@
> [...]
> -  version = "1.1";
> +  version = "1.2.0";
>    src = fetchFromGitHub {
>      owner = "romkatv";
>      repo = "powerlevel10k";
> -    rev = "9d9c50611da19044370ee759e593ccadbad32a6a";
> -    sha256 = "0jl4jamh7i8w7lp3qbbakh1wsyrrmslsrjwh9jgyvw50a83hp6fj";
> +    rev = "cb3f58d21f643d26d71f520d61a592816cca3edf";

Would it make sense to just substitute in the `version`? They both point to the same commit, but this way the `rev` shouldn't need to be updated every time.

```suggestion
    rev = "v${version}";
```
