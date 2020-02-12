From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Wed, 12 Feb 2020 00:06:25 +0000
Message-ID: <79877.rc377973154@nixpkgs.nixlore.dev>
In-Reply-To: <79877.patch.71120e0e9df2@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev> <79877.patch.71120e0e9df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#discussion_r377973154
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -117,8 +117,41 @@ rec {
> [...]
> +      getSuggestions = arg: lib.pipe (autoArgs // args) [
> +        lib.attrNames
> +        # Only use ones that are at most 2 edits away
> +        (lib.filter (lib.strings.levenshteinAtMost 2 arg))
> +        # Put strings with shorter distance first
> +        (lib.sort (x: y: lib.strings.levenshtein x arg < lib.strings.levenshtein y arg))
> +        # Only take the 5 first results
> +        (lib.take 3)

5 or 3? or is there something more?

A good evergreen comment would be "only take the first few results", using a wording that does not mirror the code.
