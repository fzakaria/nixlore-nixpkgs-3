From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotifyd: init at 0.2.4
Date: Sun, 17 Feb 2019 13:02:56 +0000
Message-ID: <55923.rc257503026@nixpkgs.nixlore.dev>
In-Reply-To: <55923.patch.0f34725ef1d3@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev> <55923.patch.0f34725ef1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923#discussion_r257503026
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -0,0 +1,46 @@
> [...]
> +  options = {
> +    services.spotifyd = {
> +      enable = mkEnableOption "spotifyd, a Spotify playing daemon";
> +
> +      dataDir = mkOption {
> +        default = "spotifyd";
> +        type = types.str;
> +        description = "The directory where spotifyd stores its state, relative to /var/lib/.";

do we need to make this configurable? Wonder about the usecases, given it's a unit with dynamic users and the "state" should be mostly caches, right?
