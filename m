From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.submodule: Replace a friendly comment by a more gentle one.
Date: Mon, 30 Oct 2017 11:43:32 +0000
Message-ID: <30961.rc147680028@nixpkgs.nixlore.dev>
In-Reply-To: <30961.patch.62bfd6521e51@nixpkgs.nixlore.dev>
References: <30961@nixpkgs.nixlore.dev> <30961.patch.62bfd6521e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30961#discussion_r147680028
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -288,8 +288,17 @@ rec {
> [...]
> -            args = { name = ""; }; }).options;
> +            # This is a work-around due to the fact that some sub-modules,
> +            # such as the one included in an attribute set, expects a "args"
> +            # attribute to be given to the sub-module. As the option
> +            # evaluation does not have any specific attribute name, we
> +            # provide a default one for the documentation.
> +            #
> +            # This is mandatorry as some option declaration might use the

mandatorry
