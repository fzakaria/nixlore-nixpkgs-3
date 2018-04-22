From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-pin: 0.1.2 -> 0.2.2
Date: Sun, 22 Apr 2018 15:40:13 +0000
Message-ID: <39323.rc183241124@nixpkgs.nixlore.dev>
In-Reply-To: <39323.patch.146dabd4aca9@nixpkgs.nixlore.dev>
References: <39323@nixpkgs.nixlore.dev> <39323.patch.146dabd4aca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39323#discussion_r183241124
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-pin/default.nix b/pkgs/tools/package-management/nix-pin/default.nix
> @@ -16,12 +16,24 @@ let self = stdenv.mkDerivation rec {
> [...]
> -  passthru = {
> -    callWithPins = path: args:
> -      import "${self}/share/nix/call.nix" {
> -        inherit pkgs path args;
> -      };
> -  };
> +  passthru =
> +    let api = import "${self}/share/nix/api.nix" { inherit pkgs; }; in

This is probably not allowed in hydra?
