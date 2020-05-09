From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: init at 0.6.3
Date: Sat, 09 May 2020 18:09:19 +0000
Message-ID: <86495.rc422527496@nixpkgs.nixlore.dev>
In-Reply-To: <86495.patch.6f460a74a175@nixpkgs.nixlore.dev>
References: <86495@nixpkgs.nixlore.dev> <86495.patch.6f460a74a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86495#discussion_r422527496
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    libnotify
> +    openssl
> +    xdotool
> +  ];
> +
> +  cargoBuildFlags = [ "--locked" ];
> +
> +  doCheck = false;

```suggestion
  # Some tests require networking.
  doCheck = false;
```

It's nice to see why something is disable in the derivation, rather than having to go to the commit/PR that introduced the change.
