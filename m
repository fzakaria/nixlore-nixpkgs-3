From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add J-Link binary package for embedded debugging
Date: Wed, 05 May 2021 00:05:24 +0000
Message-ID: <80990.rc626184655@nixpkgs.nixlore.dev>
In-Reply-To: <80990.patch.1da0ca7b8013@nixpkgs.nixlore.dev>
References: <80990@nixpkgs.nixlore.dev> <80990.patch.1da0ca7b8013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80990#discussion_r626184655
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jlink/default.nix b/pkgs/development/tools/jlink/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    name = "JLink_Linux_${version}_${architecture}.tgz";
> +    url = "https://www.segger.com/downloads/jlink#J-LinkSoftwareAndDocumentationPack";
> +    sha256 = sha256;
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontStrip = true;

I did not include the `dontStrip` in the new version. Is that something we need?
