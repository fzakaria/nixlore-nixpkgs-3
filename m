From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sat, 25 Jul 2020 21:31:28 +0000
Message-ID: <75584.rc460448674@nixpkgs.nixlore.dev>
In-Reply-To: <75584.patch.83b16885f526@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.patch.83b16885f526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r460448674
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.xml b/nixos/doc/manual/development/settings-options.xml
> @@ -0,0 +1,169 @@
> [...]
> +    environment.etc."foo.json".source =
> +      # The formats generator function takes a filename and the Nix value representing the format value
> +      # and produces a filepath with that value rendered in the format
> +      settingsFormat.generate "foo-config.json" cfg.settings;
> +
> +    # We know that `port` is assigned because we have a default value above
> +    # So we can use it here without worries
> +    networking.firewall.allowedTCPPorts = [ cfg.settings.port ];

Maybe we should avoid showing adding port to firewall whitelist since modules are not supposed to do that.
