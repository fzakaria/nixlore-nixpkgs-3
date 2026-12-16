From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 17:30:20 +0000
Message-ID: <598685.rc4950276402@nixpkgs.nixlore.dev>
In-Reply-To: <598685.patch.89f666a0c3d9@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.patch.89f666a0c3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4950276402
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216173020.v57l-KeE-q3Rfqz7AJ6ud1eTuwTES5Y0vXih2uDPGzU@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  preBuild = ''
> +    cp -r ${finalAttrs.ui} ui/build
> +    chmod -R u+w ui/build
> +  '';
> +
> +  # Test helper binary, should not be installed.

```suggestion

```
This comment could leed to confusion
