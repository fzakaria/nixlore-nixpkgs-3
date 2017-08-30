From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: provide plugins for 0.10
Date: Wed, 30 Aug 2017 09:32:34 +0000
Message-ID: <28729.rc136018669@nixpkgs.nixlore.dev>
In-Reply-To: <28729.patch.80319c123876@nixpkgs.nixlore.dev>
References: <28729@nixpkgs.nixlore.dev> <28729.patch.80319c123876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28729#discussion_r136018669
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -37,6 +37,29 @@ let
> [...]
> +    version = "0.10.2";
> +    sha256 = "1q7za7jcfqv914a3ynfl7hrqbgwcahgm418kivjrac6p1q26w502";
> +    patches = [ ./provider-path.patch ];
> +    passthru = { inherit providers withPlugins; };
> +  };
> +
> +  # TODO: make me stackable
> +  withPlugins = plugins: stdenv.mkDerivation {

this could also take `terraform:` as the first argument. Then set the passthru in the generic builder where `terraform` is a reference to self.
