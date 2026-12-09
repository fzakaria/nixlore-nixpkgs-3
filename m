From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomacro: 2.7-unstable-2024-01-07 -> 2.7-unstable-2026-12-13
Date: Wed, 09 Dec 2026 02:06:05 +0000
Message-ID: <532222.rc4850581832@nixpkgs.nixlore.dev>
In-Reply-To: <532222.patch.ec5b5a99cc85@nixpkgs.nixlore.dev>
References: <532222@nixpkgs.nixlore.dev> <532222.patch.ec5b5a99cc85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532222#discussion_r4850581832
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209020605.iB5LKwS6_4qokViPOKYs2UpWiue6-jvVIDiep0hbcIE@z>

> diff --git a/pkgs/by-name/go/gomacro/package.nix b/pkgs/by-name/go/gomacro/package.nix
> @@ -15,7 +15,26 @@ buildGoModule {
> [...]
> +  };
> +
> +  preBuild = ''
> +    if [ -d vendor ]; then
> +      chmod -R u+w vendor
> +      cp vendor/go.mod vendor/go.sum .
> +    fi
> +  '';

```suggestion
  vendorHash = "sha256-At2diJIC5YlMGEfGnkzHwOjhuVBhsNCGMg1BVrZVwFY=";
```
