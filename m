From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nixpkgs/lib/strings: add stringToValidNixPath
Date: Mon, 23 Mar 2020 18:57:08 +0000
Message-ID: <83223.rc396685161@nixpkgs.nixlore.dev>
In-Reply-To: <83223.patch.be7b101983eb@nixpkgs.nixlore.dev>
References: <83223@nixpkgs.nixlore.dev> <83223.patch.be7b101983eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83223#discussion_r396685161
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -678,4 +678,31 @@ rec {
> [...]
> +       => "foo_.stackconfig.yml"
> +       sanitizeNixPath "  " ".stack/config.yml"
> +       => "safePrefix_.stackconfig.yml"
> +  */
> +
> +  sanitizeNixPath = prefix: path:
> +    let
> +      safePrefix = if replaceStrings [" "] [""] prefix == "" then "safePrefix_" else prefix;

Should prefixing be left to consumers to figure out themselves?
