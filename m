From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Sun, 11 Feb 2018 14:01:02 +0000
Message-ID: <33898.rc167435730@nixpkgs.nixlore.dev>
In-Reply-To: <33898.patch.660806066abc@nixpkgs.nixlore.dev>
References: <33898@nixpkgs.nixlore.dev> <33898.patch.660806066abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898#discussion_r167435730
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -32,8 +62,22 @@ let
> [...]
> +      ise = lib.hasPrefix "enable";
> +      isp = lib.hasPrefix "package";
> +      cmp = lib.splitByAndCompare ise lib.compare
> +                                 (lib.splitByAndCompare isp lib.compare lib.compare);
> +    in lib.compareLists cmp (splt a) (splt b) < 0;
> +
> +  # Customly sort option list for the man page.
> +  optionsList = lib.sort (a: b: optionListLess a.name b.name) optionsListDesc;

this is the cause of the slowdown, the cost of sorting all of the options happens during every evaluation.
