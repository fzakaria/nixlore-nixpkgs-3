From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Wed, 30 Dec 2026 13:10:49 +0000
Message-ID: <579760.rc5098382767@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4407190167@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4407190167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r5098382767
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Good enough for now. Can be generalized when needed.
