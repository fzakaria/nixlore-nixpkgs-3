From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.3.1 -> 1.4.0
Date: Sun, 06 Oct 2019 19:54:48 +0000
Message-ID: <70469.rc331807187@nixpkgs.nixlore.dev>
In-Reply-To: <70469.patch.372422390fb9@nixpkgs.nixlore.dev>
References: <70469@nixpkgs.nixlore.dev> <70469.patch.372422390fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70469#discussion_r331807187
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -699,4 +699,11 @@ in {
>        };
>      };
>    };
> +
> +  imports = [
> +    (mkRemovedOptionModule ["services" "trusted_third_party_id_servers"] ''

Option path element missing, should be:
```suggestion
    (mkRemovedOptionModule [ "services" "matrix-synapse" "trusted_third_party_id_servers" ] ''
```
