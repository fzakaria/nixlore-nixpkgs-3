From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 01 Aug 2020 03:45:27 +0000
Message-ID: <75800.rc463917055@nixpkgs.nixlore.dev>
In-Reply-To: <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r463917055
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -4,16 +4,142 @@ with lib;
> [...]
> +  # If a network consists of alphanumeric chars and `_` and `-`, the network will be stored
> +  # as `/var/lib/iwd/<ssid>.<ext>`. In any other case a hex-encoded version of the SSID will
> +  # be stored with an `=` as prefix.
> +  encodeIfNeeded = file: ext: let
> +    allowedChars = stringToCharacters "01234556789abcdefghijklmnopqrstuvwxyz-_ ";
> +    skipEncoding = all (char: elem (toLower char) allowedChars) (stringToCharacters file);
> +  in
> +    "/var/lib/iwd/${if skipEncoding then file else "$(${encodeFileName} \"${file}\")"}.${ext}";

Since nothing actually needs these values at eval time, you can instead do this check during runtime in `preStart` directly.
