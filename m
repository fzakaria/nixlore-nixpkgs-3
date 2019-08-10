From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move certain GNOME3 options to programs
Date: Sat, 10 Aug 2019 11:45:57 +0000
Message-ID: <66398.rc312700263@nixpkgs.nixlore.dev>
In-Reply-To: <66398.patch.0722e88665c5@nixpkgs.nixlore.dev>
References: <66398@nixpkgs.nixlore.dev> <66398.patch.0722e88665c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66398#discussion_r312700263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpaste.nix b/nixos/modules/programs/gpaste.nix
> @@ -1,12 +1,20 @@
> [...]
>  with lib;
>  
>  {
> +
> +  # Added 2019-08-09
> +  imports = [
> +    (mkRenamedOptionModule
> +      [ "services" "gpaste" "enable" ]

```suggestion
      [ "services" "gnome3" "gpaste" "enable" ]
```
