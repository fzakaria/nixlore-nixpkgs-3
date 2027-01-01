From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box86: Migrate to by-name, modernize
Date: Fri, 01 Jan 2027 20:16:55 +0000
Message-ID: <610247.rc5118692485@nixpkgs.nixlore.dev>
In-Reply-To: <610247.patch.69d1dac8c6f8@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev> <610247.patch.69d1dac8c6f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247#discussion_r5118692485
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101201655.Gx_VxD_-YDFRfUE43rz7MbbIOcKEkZRolwONiynPako@z>

> diff --git a/pkgs/by-name/bo/box86/package.nix b/pkgs/by-name/bo/box86/package.nix
> @@ -7,20 +7,22 @@
> [...]
> -
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "box86";
>    version = "0.3.8";
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

Please separate these kinds of changes into a second commit. They make this more than just a migration.
