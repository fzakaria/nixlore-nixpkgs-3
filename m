From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Init privacyIDEA packages and modules
Date: Fri, 08 May 2020 12:02:43 +0000
Message-ID: <85687.rc422104524@nixpkgs.nixlore.dev>
In-Reply-To: <85687.rc412448120@nixpkgs.nixlore.dev>
References: <85687@nixpkgs.nixlore.dev> <85687.rc412448120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85687#discussion_r422104524
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/privacyidea.nix b/nixos/modules/services/security/privacyidea.nix
> @@ -0,0 +1,296 @@
> [...]
> +
> +      environment.systemPackages = [ python.pkgs.privacyidea ];
> +
> +      services.postgresql.enable = mkDefault true;
> +
> +      systemd.services.privacyidea = let
> +        piuwsgi = pkgs.writeText "uwsgi.json" (builtins.toJSON {
> +          uwsgi = {

Definitely.
