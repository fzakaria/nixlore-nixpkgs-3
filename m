From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Fri, 09 Aug 2019 14:03:47 +0000
Message-ID: <58209.rc312493893@nixpkgs.nixlore.dev>
In-Reply-To: <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev> <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#discussion_r312493893
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
> @@ -0,0 +1,141 @@
> [...]
> +    ];
> +  in mkIf cfg.enable {
> +
> +    assertions = flip mapAttrsToList cfg.rules (name: conf: {
> +      assertion = ! ( any (ruleName: ruleName == name) reservedSections );
> +      message = ''
> +        ${name} is a reserved keyword. Please choose
> +        a different name for the rule.

You need to include the context of this error, like mention that it's coming from the dunst module
