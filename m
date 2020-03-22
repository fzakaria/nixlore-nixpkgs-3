From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Sun, 22 Mar 2020 09:28:50 +0000
Message-ID: <78938.rc396072092@nixpkgs.nixlore.dev>
In-Reply-To: <78938.patch.6f0c1cdbd9ff@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.patch.6f0c1cdbd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r396072092
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
> @@ -24,26 +23,12 @@ let
> [...]
> -      };
> -  };
>  in
>  {
>    imports = [
>      (mkRenamedOptionModule [ "security" "duosec" "group" ] [ "security" "duosec" "groups" ])
> +    (mkRenamedOptionModule [ "security" "duosec" "ikey" ] [ "security" "duosec" "integrationKey" ])
> +    (mkRemovedOptionModule [ "security" "duosec" "skey" ] "The insecure security.duosec.skey option has been replaced by a new security.duosec.secretKeyFile option. Use this new option to store a secure copy of you key instead.")

```suggestion
    (mkRemovedOptionModule [ "security" "duosec" "skey" ] "The insecure security.duosec.skey option has been replaced by a new security.duosec.secretKeyFile option. Use this new option to store a secure copy of your key instead.")
```
