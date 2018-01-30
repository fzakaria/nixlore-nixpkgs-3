From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Better use the module type system in platform parsing
Date: Tue, 30 Jan 2018 09:20:39 +0000
Message-ID: <34400.rc164680594@nixpkgs.nixlore.dev>
In-Reply-To: <34400.patch.c5057847443a@nixpkgs.nixlore.dev>
References: <34400@nixpkgs.nixlore.dev> <34400.patch.c5057847443a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34400#discussion_r164680594
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -50,16 +83,34 @@ rec {
> [...]
>  
> -  isExecFormat = isType "exec-format";
> -  execFormats = setTypes "exec-format" {
> +  ################################################################################
> +
> +  types.openExecFormat = mkOptionType {
> +    name = "exec-format";
> +    description = "executble container used by the kernel";

typo `executable`
