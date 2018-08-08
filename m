From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Wed, 08 Aug 2018 12:47:15 +0000
Message-ID: <44556.rc208566370@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208000686@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208000686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208566370
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +    assertions = with lib; singleton {
> +      assertion = !any (hasAttrByPath [ "authority" "auth_key" ]) (mapAttrsToList (_: value: value) cfg.declSpecs);
> +      message = "services.certmgr.declSpecs are added to the Nix store rendering them world readable. Use impSpecs if you want to include auth_key";
> +    };
> +
> +    systemd.services.certmgr = mkIf cfg.enable {
> +      description = "certmgr";
> +      path = [ pkgs.bash ];

@Infinisil Finally I can answer this question. Bash is needed for certmgr when svcManager in in `command`-mode. See: https://github.com/cloudflare/certmgr#command-svcmgr-and-how-to-use-it

I've created a new test case for command-mode here: https://github.com/NixOS/nixpkgs/pull/44556/commits/27e6197ed9a4907a0cb5fa80f3ba03868314dd14
