From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 15:51:02 +0000
Message-ID: <42748.rc199353473@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199353473
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -5,28 +5,81 @@ with lib;
> [...]
> +        ''dbms.ssl.policy.${name}.public_certificate=${conf.publicCertificate}''
> +      else
> +        ''dbms.ssl.policy.${name}.public_certificate=${builtins.replaceStrings ["__policyname__"] [name] (toString conf.baseDirectory)}/${conf.publicCertificate}''
> +      }
> +      dbms.ssl.policy.${name}.revoked_dir=${builtins.replaceStrings ["__policyname__"] [name] (toString conf.revokedDir)}
> +      dbms.ssl.policy.${name}.tls_versions=${concatStringsSep "," conf.tlsVersions}
> +      dbms.ssl.policy.${name}.trust_all=${boolToString conf.trustAll}
> +      dbms.ssl.policy.${name}.trusted_dir=${builtins.replaceStrings ["__policyname__"] [name] (toString conf.trustedDir)}

This `__policyname__` replacement business isn't really necessary, because in the end you're gonna have the name at the definition anyways:

```nix
services.neo4j.policies.foo = {
  trustedDir = "/some/foo";
}
```

I'll comment below how you can use the policy name in the options default value without having to use this replacement.
