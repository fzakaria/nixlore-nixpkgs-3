From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/movim: finalPackage pattern + canonicalScheme + systemd-nspawn + fixups
Date: Thu, 10 Dec 2026 19:37:01 +0000
Message-ID: <591174.rc4878072189@nixpkgs.nixlore.dev>
In-Reply-To: <591174.patch.e258c8fead00@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev> <591174.patch.e258c8fead00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174#discussion_r4878072189
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210193701.4pIkwSFHpdEaS5AyHTrPn7SSB9HFwbAmEbIH8nlI2i4@z>

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -609,6 +511,105 @@ in
> [...]
>      services = {
>        movim = {
> +        finalPackage =
> +          let
> +            appDir = "$out/share/php/movim";
> +
> +            findTextFileNames = lib.concatStringsSep " -o " (
> +              map (n: ''-iname "*.${n}"'') [

```suggestion
            findTextFileNames = lib.concatMapStringsSep " -o " (n: ''-iname "*.${n}"'') [
```
https://noogle.dev/f/lib/concatMapStringsSep/ :)
