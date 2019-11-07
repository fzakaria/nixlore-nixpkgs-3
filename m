From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Thu, 07 Nov 2019 05:44:07 +0000
Message-ID: <68620.rc343484237@nixpkgs.nixlore.dev>
In-Reply-To: <68620.patch.b08f56c82b8f@nixpkgs.nixlore.dev>
References: <68620@nixpkgs.nixlore.dev> <68620.patch.b08f56c82b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620#discussion_r343484237
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -286,6 +286,16 @@ in rec {
> [...]
> +          # spits out. Unfortunately, that fails to account for many real-life packages
> +          # that have variants or dashes followed by number in their name.
> +          # Since many of packages in nixpkgs already have pname corresponding
> +          # to project name, we will export it here. We will fallback to the parseDrvName
> +          # algorithm when pname is not present.
> +          # We handle the version similarly.
> +          pname = attrs.pname or (builtins.parseDrvName attrs.name).name;
> +          version = attrs.version or ((x: if x != "" then x else null) (builtins.parseDrvName attrs.name).version);

I agree with @volth that we should not have these fallbacks to `parseDrvName` because it is surprising to me that it would work like that. `pname` typically goes into `name`, so it is weird for `name` to go into `pname` in some cases.

Without these fallbacks the change seems quite uncontroversial. You are just saying make the attrs available in meta if they were passed in to mkDerivation.
