From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notary: init at 0.5.1
Date: Fri, 15 Dec 2017 17:25:42 +0000
Message-ID: <32712.rc157255679@nixpkgs.nixlore.dev>
In-Reply-To: <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev> <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712#discussion_r157255679
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    shortname = "notary";
> +    name = "${shortname}-${version}";
> +    version = "0.4.3";
> +
> +    src = fetchurl {
> +        url = "https://github.com/theupdateframework/notary/releases/download/v${version}/${shortname}-${metadata.arch}";
> +        sha256 = metadata.sha256;
> +    };

Any reason not to compile from source? The build looks straight forward and would not require to constraint platforms: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=notary-git
