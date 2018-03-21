From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Wed, 21 Mar 2018 14:45:18 +0000
Message-ID: <32960.rc176107938@nixpkgs.nixlore.dev>
In-Reply-To: <32960.rc176081649@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev> <32960.rc176081649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#discussion_r176107938
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prosody.nix b/nixos/tests/prosody.nix
> @@ -0,0 +1,71 @@
> +import ./make-test.nix {
> +  name = "prosody";
> +
> +  machine = { config, pkgs, ... }: {
> +    services.prosody.enable = true;
> +    environment.systemPackages = let
> +      sendMessage = pkgs.writeScriptBin "send-message" ''
> +        #!{pkgs.python3.interpreter}

Test is now finished! This was harder than expected, sorry for the inconvenience.
