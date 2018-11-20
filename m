From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Tue, 20 Nov 2018 00:17:34 +0000
Message-ID: <50212.rc234830067@nixpkgs.nixlore.dev>
In-Reply-To: <50212.patch.9c8fd412248a@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev> <50212.patch.9c8fd412248a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#discussion_r234830067
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -66,6 +66,44 @@ rec {
> [...]
> +          "armv6l" = "arm";
> +          "armv7l" = "arm";
> +          "armv7a" = "arm";
> +          "i686" = "i386";
> +          "powerpc64le" = "ppc64";
> +        }.${final.parsed.cpu.name} or final.parsed.cpu.name;
> +
> +      emulator = pkgs: let

@ericson2314 How do you feel about putting this in lib/systems/default.nix? I want to avoid sticking it in "pkgs" as that is only really supposed to contain callPackage usages.
