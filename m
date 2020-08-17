From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Mon, 17 Aug 2020 13:19:04 +0000
Message-ID: <85103.rc471472318@nixpkgs.nixlore.dev>
In-Reply-To: <85103.patch.2aacb90748d2@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev> <85103.patch.2aacb90748d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#discussion_r471472318
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
> @@ -0,0 +1,294 @@
> [...]
> +    /*** example value ***
> +    wrapOut ? {
> +      XDG_DATA_DIRS = "$out/share";
> +      PYTHONPATH = "$out/${pkgs.python3.sitePackages}";
> +    },
> +    */
> +    wrapOut ? {},
> +  }:

I wonder if you consider targetting wrappers in-scope? For example, `fwupd` needs to exclude EFI files from being wrapped; `gjs` only wants to wrap installed tests…
