From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] specialisation: replace nesting with named configurations
Date: Fri, 06 Mar 2020 14:41:18 +0000
Message-ID: <81848.rc388940152@nixpkgs.nixlore.dev>
In-Reply-To: <81848.patch.ec2d28e3233c@nixpkgs.nixlore.dev>
References: <81848@nixpkgs.nixlore.dev> <81848.patch.ec2d28e3233c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81848#discussion_r388940152
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -142,6 +133,11 @@ let
>  in
>  
>  {
> +  imports = [
> +    (mkRemovedOptionModule [ "nesting" "children" ] "Use `specialisation.«name» = { inheritParentConfig = true; configuration = { ... }; }` instead.")
> +    (mkRemovedOptionModule [ "nesting" "clone" ] "Use `specialisation.«name».configuration = { ... }` instead.")

Same as the comment above - `nesting.children` replacement should set `inheritParentConfig = false;`
