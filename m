From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Wed, 12 Aug 2020 21:47:10 +0000
Message-ID: <82743.rc469565661@nixpkgs.nixlore.dev>
In-Reply-To: <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r469565661
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.xml b/nixos/doc/manual/development/settings-options.xml
> @@ -167,13 +167,50 @@ in {
> [...]
> +    };
> +
> +  };
> +  default = {};
> +  description = ''
> +    Configuration for foo, see
> +    &lt;link xlink:href="https://example.com/docs/foo"/&gt;
> +    for supported values.

Suggestion:   _for supported settings. These settings are written as FORMAT to FILENAME. Items must be specified as TYPES, which are converted according to SEMANTICS._

Perhaps `pkgs.formats` can be of help by providing a boilerplate sentence. "Native Nix values" is inaccurate and vague. https://nixos.org/nix/manual/#builtin-toJSON is a good example of the TYPES and SEMANTICS part:

> Strings, integers, floats, booleans, nulls and lists are mapped to their JSON equivalents. Sets (except derivations) are represented as objects. Derivations are translated to a JSON string containing the derivation’s output path. Paths are copied to the store and represented as a JSON string of the resulting store path.

I'm don't know what's the best interface for this but all four capitalized aspects should be in the generated docs and the examples should represent a good module.
