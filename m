From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Fri, 14 Apr 2017 06:31:13 +0000
Message-ID: <23026.rc111535266@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111535266
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -123,6 +123,9 @@ let
>        $machine->succeed("type -tP ps | tee /dev/stderr") =~ /.nix-profile/
>            or die "nix-env failed";
>  
> +      # This should do nothing
> +      $machine->succeed("nixos-rebuild switch >&2");

FYI, `nixos-rebuild switch` does not do nothing.  In all cases, even if this is the same as the previous system, it will still create a new generation to the system profile, update the symbolic link, and run the activation script.

Maybe, what you should be testing is the the `current-system` still targets the same path in the `/nix/store`, to check the the output is the same.
