From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-nix-serve: Add some hint on howto get valid signing keys.
Date: Tue, 19 Feb 2019 18:13:11 +0000
Message-ID: <56004.rc258164935@nixpkgs.nixlore.dev>
In-Reply-To: <56004.patch.9f3fe63b5f49@nixpkgs.nixlore.dev>
References: <56004@nixpkgs.nixlore.dev> <56004.patch.9f3fe63b5f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56004#discussion_r258164935
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
> @@ -31,6 +31,9 @@ in
>          default = null;
>          description = ''
>            The path to the file used for signing derivation data.
> +          Generate with: nix-store --generate-binary-cache-key cache.example.com-1 nix-serve.sec nix-serve.pub

Can we use the same example as in the Nix and nix-store manuals for consistency? Perhaps even refer to the man page as well.

```nix-store --generate-binary-cache-key key-name secret-key-file public-key-file```
