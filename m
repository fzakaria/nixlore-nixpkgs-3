From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Wed, 05 Feb 2020 22:27:11 +0000
Message-ID: <68897.rc375543533@nixpkgs.nixlore.dev>
In-Reply-To: <68897.patch.fb05afd78dc6@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.patch.fb05afd78dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r375543533
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
> @@ -8,6 +8,11 @@ case "$1" in
>    --hash|--revision)
>      echo "@revision@"
>      ;;
> +  --json)
> +    cat <<EOF
> +{"nixosVersion": "@version@", "nixpkgsRevision": "@revision@", "configurationRevision": "@configurationRevision@"}
> +EOF

Couldn't we replace a more generic `@nixosVersionJSONPayload@` with a properly serialized JSON value, rather than embedding a couple ad-hoc properties in the flow of the script?
