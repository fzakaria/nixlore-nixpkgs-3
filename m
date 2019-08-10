From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract NixOS options documentation generation to a function
Date: Sat, 10 Aug 2019 12:25:57 +0000
Message-ID: <66328.rc312701291@nixpkgs.nixlore.dev>
In-Reply-To: <66328.rc312063860@nixpkgs.nixlore.dev>
References: <66328@nixpkgs.nixlore.dev> <66328.rc312063860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66328#discussion_r312701291
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  # Customly sort option list for the man page.
> +  optionsList = lib.sort optionLess optionsListDesc;
> +
> +  # Convert the list of options into an XML file.
> +  optionsXML = builtins.toFile "options.xml" (builtins.toXML optionsList);
> +
> +in rec {
> +  # The NixOS options in JSON format.

https://github.com/NixOS/nixpkgs/pull/66436
