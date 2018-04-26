From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhparams: Introduce a 'stateful' option
Date: Thu, 26 Apr 2018 14:55:02 +0000
Message-ID: <39526.rc184419610@nixpkgs.nixlore.dev>
In-Reply-To: <39526.patch.81fc2c35097f@nixpkgs.nixlore.dev>
References: <39526@nixpkgs.nixlore.dev> <39526.patch.81fc2c35097f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39526#discussion_r184419610
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
> @@ -1,10 +1,38 @@
> [...]
> +
> +  paramsSubmodule = { name, config, ... }: {
> +    options.bits = mkOption {
> +      type = types.addCheck types.int (b: b >= 16) // {
> +        name = "bits";
> +        description = "integer of at least 16 bits";
> +      };
> +      default = 4096;

I think a default of 4096 is maybe too much? See https://github.com/certbot/certbot/pull/4973 ; Let's Encrypt supposedly know what they are doing and use a pre-generated 2048-bit DH params (and using the same DH params as others is quite bad, even compared to lower bit size, if I correctly remember the attacks available -- because it increases by as much the value of breaking the group).

Basically I don't have anything personal against 4096, but fear it may re-start the arms race: people like having “more security” than their distributions, and having NixOS already having more security than is actually useful (I personally don't know whether a real-size quantum computer will come before or after our being able to break 2048-bit keys, let alone 3072-bit ones -- see [wikipedia](https://en.wikipedia.org/wiki/Diffie%E2%80%93Hellman_key_exchange#Practical_attacks_on_Internet_traffic) for some numbers).

So basically, I'd have set it to 3072 in order to both decrease build time and avoid having people setting it to 8192 and complaining about how slow things are, but that's just my opinion. :)
