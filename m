From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nixpkgs/lib/strings: add stringToValidNixPath
Date: Mon, 23 Mar 2020 16:13:45 +0000
Message-ID: <83223.rc396573169@nixpkgs.nixlore.dev>
In-Reply-To: <83223.rc396567543@nixpkgs.nixlore.dev>
References: <83223@nixpkgs.nixlore.dev> <83223.rc396567543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83223#discussion_r396573169
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -678,4 +678,31 @@ rec {
> [...]
> +     Example:
> +       stringToValidNixPath "foo_" ".stack/config.yml"
> +       => "foo_.stackconfig.yml"
> +       stringToValidNixPath "  " ".stack/config.yml"
> +       => "safePrefix_.stackconfig.yml"
> +  */
> +
> +  stringToValidNixPath = prefix: path:

That sounds much better!
