From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: init at 2.3.0
Date: Tue, 22 Jan 2019 03:27:48 +0000
Message-ID: <54434.rc249631348@nixpkgs.nixlore.dev>
In-Reply-To: <54434.patch.b73c41647043@nixpkgs.nixlore.dev>
References: <54434@nixpkgs.nixlore.dev> <54434.patch.b73c41647043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54434#discussion_r249631348
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  # Required for the program to properly load its SVG assets
> +  postPatch = ''
> +    substituteInPlace bin/gscan2pdf --replace "/usr/share/gscan2pdf" "$out/share/icons"
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share

Apparently, `buildPerlPackage` [defaults](https://github.com/NixOS/nixpkgs/blob/c076bd22338f1c31ee09fb8b4123407ee14337e8/pkgs/development/perl-modules/generic/default.nix#L19) to `pure_install` make target. You need to override it with

```nix
  installTargets = [ "install" ];
```
