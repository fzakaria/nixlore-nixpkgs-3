From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 11:30:22 +0000
Message-ID: <553364.rc4585160569@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585160569
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116113022.W0tPZOUiXVgJfpK3wiYoOEhNVo5EUTZK-47tWw9ZdAY@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +
> +    # Inputs
>  
> -        subOptions =
> +    `mode` (optional, default `"input"`)
> +
> +    : When `"input"`, only options without defaults are marked in `required`.
> +      When `"output"`, all evaluated options are marked in `required`.

These claims on `required` status seem to have taken into account [clan's insights](https://clan.lol/blog/json-schema-two/) on outputs vs inputs, but is in practice complicated by nix's lazy semantics: an option like [`services.displayManager.dux-greeter.compositor.name`](https://search.nixos.org/options?channel=unstable&query=niri&type=options#show=option%253Aservices.displayManager.dux-greeter.compositor.name) is listed as a string type without default value, for one. If a configuration editor like [nixos-conf-editor](https://github.com/snowfallorg/nixos-conf-editor) were to (whether or not using JSON Schema) allow editing a NixOS configuration - an option space that arguably would technically include that option - should a NixOS configuration then not validate (or allow submission) until that particular value had been filled?

This example demonstrates that, given in practice the use of an option may not end up evaluated, in this case at least due to a check like `mkIf config.services.displayManager.dux-greeter.enable` evaluating false (if not further such checks), whether something is _actually_ required may not always come down to whether they have `default` (explicit or implicit) values.

JSON Schema accommodates some such nuances using its support for [conditionals](https://json-schema.org/understanding-json-schema/reference/conditionals#ifthenelse), although some form generation libraries (RJSF?) iirc preceded that draft and had settled for handling that using `UISchema`s.
One could potentially somehow parse the relevant nix expressions into that, or even have nix evaluation itself settle requiredness (rust implementations of the nix evaluator could potentially get wasm targets for running [in](https://github.com/ngi-nix/forge/pull/1094/changes/584ac74cf90bcdc8277019b63c00ebeee5531198) the [browser](https://github.com/numtide/iets/pull/377)), tho UI generation might prefer the JSON Schema level conditionals.

Even then, using either route evaluating this may further be subject to the halting problem.

While the form generation use-case may imply handling input validation, I hadn't put as much thought into LSP/IDE needs on this, fwiw.
