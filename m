From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 16:31:19 +0000
Message-ID: <57123.rc321815406@nixpkgs.nixlore.dev>
In-Reply-To: <57123.patch.c7d13f083a57@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev> <57123.patch.c7d13f083a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#discussion_r321815406
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -356,6 +365,30 @@ rec {
> [...]
> +      getSubOptions = elemType.getSubOptions;
> +      getSubModules = elemType.getSubModules;
> +      substSubModules = m: functionTo (elemType.substSubModules m);
> +    };
> +
> +    # An opaque value. The result of evaluation of an option of this
> +    # type is a list of { file, value } pairs describing all the
> +    # values assigned to this option (with corresponding files where

Isn't this the complete opposite of opaque? Having access to all assignments is as transparent as can be, nothing gets hidden, maybe it should be called `passthru` instead?
