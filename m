From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Fri, 02 Mar 2018 15:14:27 +0000
Message-ID: <36168.rc171872796@nixpkgs.nixlore.dev>
In-Reply-To: <36168.rc171866178@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev> <36168.rc171866178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#discussion_r171872796
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -403,6 +403,15 @@ rec {
> [...]
> +  /* Get string of the first two parts (major and minor in "Semantic Versioning")
> +     of a version.
> +
> +     Example:
> +       majorMinorVersion "1.2.3"
> +       => "1.2"
> +  */
> +  majorMinorVersion = v: builtins.concatStringsSep "." (lib.lists.take 2 (splitString "." v));

But maybe this becomes clear when it is used in the code and the passed variable is called `version`.
