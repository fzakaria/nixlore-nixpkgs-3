From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: better tor config
Date: Tue, 22 Aug 2017 01:50:46 +0000
Message-ID: <28338.rc134369049@nixpkgs.nixlore.dev>
In-Reply-To: <28338.patch.2c4a925ab07e@nixpkgs.nixlore.dev>
References: <28338@nixpkgs.nixlore.dev> <28338.patch.2c4a925ab07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28338#discussion_r134369049
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -330,79 +458,123 @@ in
> [...]
> +                     type = types.str;
> +                     default = "127.0.0.1";
> +                     description = "Mapping destination host.";
> +                   };
> +
> +                   toPort = mkOption {
> +                     type = types.str;
> +                     defaultText = "port";

This should be unnecessary, right?
