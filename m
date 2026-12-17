From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Thu, 17 Dec 2026 08:36:51 +0000
Message-ID: <553735.rc4959368705@nixpkgs.nixlore.dev>
In-Reply-To: <553735.patch.aa7ecfa52eaf@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev> <553735.patch.aa7ecfa52eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#discussion_r4959368705
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -186,11 +226,48 @@ rec {
> [...]
> +
> +    :::
> +  */
> +  mkEnabledOption =
> +    name:
> +    mkToggleOption {
> +      default = true;
> +      inherit name;

```suggestion
  mkEnabledOption =
    name:
    let
      description = "${name} is enabled";
      in
    mkToggleOption {
      default = true;
      inherit description;
```
It should be clear, what's going on
