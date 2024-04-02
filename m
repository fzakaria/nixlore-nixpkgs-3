From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Clarissa: init at 1.0-80-g00c2581
Date: Tue, 02 Apr 2024 20:39:44 +0000
Message-ID: <69660.rc1548577607@nixpkgs.nixlore.dev>
In-Reply-To: <69660.patch.5d25b4714265@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev> <69660.patch.5d25b4714265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660#discussion_r1548577607
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3621,6 +3621,10 @@ with pkgs;
>  
>    clairvoyance = callPackage ../tools/security/clairvoyance { };
>  
> +  clarissa = callPackage ../tools/networking/clarissa { };
> +  clar = callPackage ../tools/networking/clarissa/clar.nix { };
> +  clar-oui = callPackage ../tools/networking/clarissa/oui.nix { };

Sorry for the late reply, this will work:

```suggestion
  inherit ({
    clarissa = callPackage ../tools/networking/clarissa { };
    clar = callPackage ../tools/networking/clarissa/clar.nix { };
    clar-oui = callPackage ../tools/networking/clarissa/oui.nix { };
  }) clarissa clar clar-oui;
```
