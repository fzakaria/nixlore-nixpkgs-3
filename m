From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Wed, 29 Sep 2021 19:30:05 +0000
Message-ID: <59999.rc718821919@nixpkgs.nixlore.dev>
In-Reply-To: <59999.rc716070278@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.rc716070278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r718821919
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -1,43 +1,57 @@
> [...]
> +      mv "$out/src.zip" "$renamed"
> +      unpackFile "$renamed"
> +      rm -r "$out"
>  
> -  nativeBuildInputs = [ canonicalize-jars-hook unzip pkg-config ];
> +      mv "$unpackDir" "$out"
> +    '';
> +  };

Yeah. Per the comment above:

```nix
  # Alas, the Eclipse Project apparently doesn't produce source-only
  # releases of SWT.  So we just grab a binary release and extract
  # "src.zip" from that.
```
