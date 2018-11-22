From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi-cli: Init at 1.1.1
Date: Thu, 22 Nov 2018 01:31:24 +0000
Message-ID: <50892.rc235579971@nixpkgs.nixlore.dev>
In-Reply-To: <50892.patch.0da6575a63d5@nixpkgs.nixlore.dev>
References: <50892@nixpkgs.nixlore.dev> <50892.patch.0da6575a63d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50892#discussion_r235579971
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-cli/default.nix b/pkgs/applications/video/kodi-cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +let
> +  pkgName = "kodi-cli";
> +  version = "1.1.1";
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = pkgName + "-" + version;

Something more popular in nixpkgs would be
```suggestion
  name = "kodi-cli-${version}";
```

And move the `version = "1.1.1";` into the set doing away with the `let in`.
