From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotifyd: init at 0.2.4
Date: Sun, 17 Feb 2019 13:01:13 +0000
Message-ID: <55923.rc257502971@nixpkgs.nixlore.dev>
In-Reply-To: <55923.patch.0f34725ef1d3@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev> <55923.patch.0f34725ef1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923#discussion_r257502971
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +      dataDir = mkOption {
> +        default = "spotifyd";
> +        type = types.str;
> +        description = "The directory where spotifyd stores its state, relative to /var/lib/.";
> +      };
> +
> +      config = mkOption {

could this be made an attrset instead, which gets assembled into config below the `[global]` section?
