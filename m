From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apery: unbreak src, correct updateScript to bump cargoHash
Date: Wed, 16 Dec 2026 21:21:24 +0000
Message-ID: <603374.rc4953424872@nixpkgs.nixlore.dev>
In-Reply-To: <603374.patch.0402650dbb64@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev> <603374.patch.0402650dbb64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374#discussion_r4953424872
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216212124.yzhN4ClNzys7u_Fd80oOOemGGAYb_9iz7SYqQYX9utE@z>

> diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
> @@ -53,10 +55,18 @@ rustPlatform.buildRustPackage {
> [...]
> +      tagPrefix = "v";
> +      branch = "master";
> +    })
> +    (nix-update-script {
> +      # Updating `cargoHash`
> +      extraArgs = [ "--version=skip" ];
> +    })
> +  ];

This is exciting! I had no idea this was an option!

That said, I also think it's unnecessarily complicated. I've just tested, and the following works well for me:

```nix
nix-update-script {
  extraArgs = [
    "--version=branch"
    "--version-regex=v(.*)"
  ];
}
```
