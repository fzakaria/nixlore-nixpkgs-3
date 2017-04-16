From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Sun, 16 Apr 2017 14:33:52 +0000
Message-ID: <23026.rc111685220@nixpkgs.nixlore.dev>
In-Reply-To: <23026.rc111535266@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.rc111535266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111685220
X-GitHub-Login: copumpkin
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

I ended up taking this out since it doesn't really do much, and I don't want to test basic functionality of `nixos-rebuild switch` in this test.
