From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Fri, 26 Jun 2020 07:17:42 +0000
Message-ID: <78640.rc446009993@nixpkgs.nixlore.dev>
In-Reply-To: <78640.rc377100131@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.rc377100131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r446009993
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/secrets.nix b/lib/secrets.nix
> @@ -0,0 +1,75 @@
> [...]
> +    name = "secret path";
> +    check = x: path.check x && (
> +      # Secrets shouldn't be path literals because those could be copied into the store
> +      # Secrets also shouldn't be in /nix/store through other means
> +      builtins.typeOf x != "path" && ! hasPrefix builtins.storeDir (toString x)
> +      # Unless this is explicitly wanted with secretInNixStore
> +      || x._secretInNixStore or false);
> +    checkFailedMessage = x: optionalString (path.check x) "If you want to import the secret into the globally readable Nix store, use lib.secretInNixStore on the value.";

Instead of `secretInNixStore`, which may still be interpreted as being secure/encrypted, I would call it something more ominous like `unprotectedSecretPath`.
