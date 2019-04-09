From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: add tls_config
Date: Tue, 09 Apr 2019 12:56:24 +0000
Message-ID: <56017.rc273476188@nixpkgs.nixlore.dev>
In-Reply-To: <56017.patch.da7aeb1b7d24@nixpkgs.nixlore.dev>
References: <56017@nixpkgs.nixlore.dev> <56017.patch.da7aeb1b7d24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56017#discussion_r273476188
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -373,6 +381,48 @@ let
>      };
>    };
>  
> +  promTypes.tls_config = types.submodule {
> +    options = {
> +      ca_file = mkOption {
> +        type = types.nullOr types.path;

Please change the type to `types.nullOr types.str`. 

Using a path like:

```nix
{
  tls_config = {
    ca_file = ./my-secret-ca-file;
  };
}
```

causes `./my-secret-ca-file` to end up in the world-readable Nix store. We shouldn't force users to store their secrets there.

When using a string users can specify a path which is relative to the target system like `"/run/keys/my-secret-ca-file"` for example. This then won't cause that file to be copied to the Nix store.

If users do want to store their secret in the Nix store they can always use:

```nix
{
  tls_config = {
    ca_file = "${./my-secret-ca-file}";
  };
}
```
