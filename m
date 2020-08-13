From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Thu, 13 Aug 2020 05:35:45 +0000
Message-ID: <82743.rc469706992@nixpkgs.nixlore.dev>
In-Reply-To: <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r469706992
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/freeform-modules.xml b/nixos/doc/manual/development/freeform-modules.xml
> @@ -0,0 +1,69 @@
> [...]
> +  <para>
> +   The following shows a submodule assigning a freeform type that allows arbitrary attributes with <literal>str</literal> values below <literal>settings</literal>, but also declares an option for the <literal>settings.port</literal> attribute to have it type-checked and assign a default value.
> +  </para>
> + <programlisting>
> +{ lib, config, ... }: {
> +
> +  options.settings = lib.mkOption {
> +    default = {};

This example will be used as a starting point by some module authors. Ideally it'd be a complete example like the one in settings-options.
Adding a description and example here makes the example more complete, but less relevant to the text.
Perhaps instead of setting the default, we could use that line to cross-reference the more complete example `ex-settings-typed-attrs` to use as a starting point.
