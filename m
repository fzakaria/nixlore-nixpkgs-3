From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Wed, 28 Oct 2026 23:33:15 +0000
Message-ID: <579760.rc4407190167@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4407190167
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028233315.8VsIHj8ZUBD02x26gB5MHdMw41yX5ri4vBpQax2kLqY@z>

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -207,6 +421,22 @@ let
> [...]
> +    dir="${sharedDir}/$id"
> +    mkdir -p "$dir"
> +    ${coreutils}/bin/id -un > "$dir/own-user"
> +    ${coreutils}/bin/id -gn > "$dir/own-group"
> +    echo "$$" > "$dir/pid"
> +    exec "${coreutils}/bin/sleep" infinity
> +  '';
> +

For portability I think we should turn this into a parameter that e.g. systemd's call of the suite provides. That way e.g. nix-darwin could implement the same interface without coreutils.
So that means documenting in the tester doc what this program should do.
