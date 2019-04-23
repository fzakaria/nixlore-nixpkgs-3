From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 03:46:08 +0000
Message-ID: <55413.rc277509358@nixpkgs.nixlore.dev>
In-Reply-To: <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277509358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +      parts = builtins.split "([A-Z0-9]+)" name;
> +      partsToKey = parts: removePrefix "_" (foldl' (key: x:
> +        if isList x then key + "_" + head x
> +        else if key != "" && elem (substring 0 1 x) lowerChars then # to handle e.g. [ "disable" [ "2FAR" ] "emember" ]
> +          let last = stringLength key - 1;
> +          in substring 0 last key + optionalString (substring (last - 1) 1 key != "_") "_" + substring last 1 key + toUpper x
> +        else key + toUpper x) "" parts);
> +    in partsToKey parts;

You do bring up an interesting point with this which I haven't thought about. As I understand, you modify keys `fooBarBaz` to `FOO_BAR_BAZ` as that's the environment variables bitwarden_rs looks for. Originally the idea in the RFC was to just use the same keys literally, but this wouldn't be very nice with bitwarden_rs.

I like how this is done, but you should add this to the `config` option description, to indicate how keys get transformed.
