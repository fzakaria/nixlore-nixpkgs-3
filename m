From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 20:33:43 +0000
Message-ID: <36274.rc173560667@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173483822@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173483822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173560667
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -577,14 +587,64 @@ sub multiLineList {
> [...]
> +  #
> +  # into your ~/.config/nixpkgs/config.nix file.
> +  #
> +  # Finally, note that if you don't use the NixOS channels, you can
> +  # still use nix-env by running it directly from the nixpkgs tree like so
> +  #
> +  # \$ nix-env -f . -qaP '.*wget.*'
> +

@edolstra Well, it is half of the point — the other half is that we have too many different evaluation contexts to ever be sure that `allowUnfree` is not silently true in one of them.

(I do _personally_ agree with the point you make, although I value the fail-safe part more and I am not sure if people stopping opening issues like #17126 is worth documenting this in more places)
