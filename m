From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 01 Aug 2020 03:53:31 +0000
Message-ID: <75800.rc463917604@nixpkgs.nixlore.dev>
In-Reply-To: <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r463917604
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -22,8 +148,29 @@ in {
> [...]
> +        inherit (content) file;
> +        local = encodeIfNeeded file content.extension;
> +      });
> +    in ''
> +      find /var/lib/iwd -type l -lname '${builtins.storeDir}/*' ${optionalString (ssids != {}) ''
> +        -not \( ${concatMapStringsSep " -o " ({ local, ... }: "-name '${baseNameOf local}*'") ssids} \) \
> +      ''} \
> +        | xargs -I {} rm -f {}

This seems really complicated and I'm having a hard time grasping what it actually does. I think some comments would help a lot with that. You could also use `find`'s `-exec` option to simplify this a bit.
