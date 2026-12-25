From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ccache: love and attention
Date: Fri, 25 Dec 2026 15:10:38 +0000
Message-ID: <592824.rc5055713939@nixpkgs.nixlore.dev>
In-Reply-To: <592824.patch.1abe4c8e08a7@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev> <592824.patch.1abe4c8e08a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824#discussion_r5055713939
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225151038.ycMr3CWGL2GoZVX-kYbATJ1dFpipKsHLp1pPDcvYvkA@z>

> diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
> @@ -7,6 +7,36 @@
> [...]
> +    if builtins.isBool value then
> +      lib.boolToString value
> +    else if builtins.isList value then
> +      builtins.concatStringsSep " " (map toString value)
> +    else
> +      toString value;
> +
> +  sloppinessEnum = lib.types.enum [

Is a special check really necessary? (I'm just worried about the maintenance burden.)
