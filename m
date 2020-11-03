From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong documentation for non-free packages
Date: Tue, 03 Nov 2020 22:01:54 +0000
Message-ID: <67830.c721397243@nixpkgs.nixlore.dev>
In-Reply-To: <67830@nixpkgs.nixlore.dev>
References: <67830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67830#issuecomment-721397243
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this issue still a problem?

Currently (and probably since 20.03, which included 9b090ccbca3f7dd26d91db06e96e8bf8282c37ca), https://nixos.org/manual/nixpkgs/stable/#sec-allow-unfree states:

> * It is possible to permanently allow individual unfree packages, while still blocking unfree packages by default using the `allowUnfreePredicate` configuration option in the user configuration file.
> 
>   This option is a function which accepts a package as a parameter, and returns a boolean. The following example configuration accepts a package and always returns false:
> 
>   ```nix
>   {
>     allowUnfreePredicate = (pkg: false);
>   }
>   ```
> 
>   For a more useful example, try the following. This configuration only allows unfree packages named flash player and visual studio code:
> 
>   ```nix
>   {
>     allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
>       "flashplayer"
>       "vscode"
>     ];
>   }
>   ```

This should work with packages that define `name` as well as with packages that define `pname`, as it's `lib.getName`'s very purpose to abstract over those variations:
https://github.com/NixOS/nixpkgs/blob/747d5a3dbf1758ae4ef8037429337c029a9e76d0/lib/strings.nix#L475-L490
