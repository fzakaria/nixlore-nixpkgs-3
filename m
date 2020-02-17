From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Mon, 17 Feb 2020 16:03:17 +0000
Message-ID: <79900.rc380263777@nixpkgs.nixlore.dev>
In-Reply-To: <79900.rc380080149@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.rc380080149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r380263777
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dhall-modules/dhall-packages.nix b/pkgs/development/dhall-modules/dhall-packages.nix
> @@ -0,0 +1,66 @@
> [...]
> +            (k8s_fee24c.override { file = "types/io.k8s.api.core.v1.PodTemplateSpec.dhall"; })
> +            Prelude."12.0.0"
> +            (Prelude."12.0.0".override { file = "JSON/package.dhall"; })
> +            (Prelude."12.0.0".override { file = "JSON/Type"; })
> +            (Prelude."12.0.0".override { file = "Map/Type"; })
> +          ];
> +        };
> +  }

@Profpatsch: My plan was to follow this up with a `dhall-to-nixpkgs` utility, which would play a role similar to other `*2nix` utilities like `cabal2nix`.  You would give it a source directory or a URL as input and it would translate that to a derivation matching the style as those underneath `./pkgs/development/dhall-modules`

Essentially the tool would:

* Guess the name of the Dhall package from the directory name or URL
* Obtain all external dependencies by scanning transitive relative imports
* Turn those external dependencies into the `dependencies` field of `buildDhallPackage` (using the same rule for inferring package names)

For example, if it were to see an external dependency of the form:

```dhall
https://raw.githubusercontent.com/${user}/${repo}/${version}/${path}
```

Then it would add this to the `dependencies` list:

```dhall
  (repo."${version}".override { file = path })
```

... or we could include the `user` in the package name, too, in order to minimize conflicts.

Then the next logical step would be writing a `callDhall2Nixpkgs` analogous to `callCabal2nix`
