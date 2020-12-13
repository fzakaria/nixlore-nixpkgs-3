From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Sun, 13 Dec 2020 22:28:17 +0000
Message-ID: <56985.rc542020159@nixpkgs.nixlore.dev>
In-Reply-To: <56985.rc263147506@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.rc263147506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r542020159
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +                # Pad "regular" to be as wide as "directory" for aligned output.
> +                formattedType = if type == "regular" then "regular  " else type;
> +              in
> +              if debugEnableTracing
> +                then builtins.trace "${prefix}${action} ${formattedType} ${fullPath}"
> +                else id;
> +          in
> +            tracing isSourceInput;

Done.
