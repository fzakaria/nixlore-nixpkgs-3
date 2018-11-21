From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Wed, 21 Nov 2018 07:18:49 +0000
Message-ID: <48423.rc235274217@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235274217
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,197 @@
> [...]
> +        echo "      ...and passing UUID=$fs_spec on startup." >&2
> +      elif (( ${#matchingConfFiles[@]} > 1 )); then
> +        # The legacy wrapper would silently use the first file and ignore
> +        # others, but... no.
> +        echo "ERROR: Passed a bare UUID, but multiple configuration files match it:" >&2
> +        printf ' - %q\n' "${matchingConfFiles[@]}" >&2
> +        echo "Unable to continue." >&2
> +        exit 1

This is exactly what `die "Unable to continue."`  would do, right?
