From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Fri, 19 Jan 2018 14:06:32 +0000
Message-ID: <33898.rc162629720@nixpkgs.nixlore.dev>
In-Reply-To: <33898.patch.660806066abc@nixpkgs.nixlore.dev>
References: <33898@nixpkgs.nixlore.dev> <33898.patch.660806066abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898#discussion_r162629720
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -32,8 +48,22 @@ let
> [...]
> +    in lib.compareLists cmp (splt a) (splt b) < 0;
> +
> +  # Customly sort option list for the man page.
> +  optionsList'' = lib.sort (a: b: optionListLess a.name b.name) optionsList';
> +
>    # Convert the list of options into an XML file.
> -  optionsXML = builtins.toFile "options.xml" (builtins.toXML optionsList');
> +  optionsXML = builtins.toFile "options.xml" (builtins.toXML optionsList'');

I'm worried about the `''` being confusing here, since it is identical to otherwise valid Nix syntax. Is there a better variable name you can imagine?
