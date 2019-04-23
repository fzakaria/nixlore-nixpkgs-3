From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 21:17:56 +0000
Message-ID: <55413.rc277875878@nixpkgs.nixlore.dev>
In-Reply-To: <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277875878
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +        Based on the attributes passed to this config option a environment file will be generated
> +        that is passed to bitwarden_rs's systemd service.
> +
> +        The available configuration options can be found in
> +        <link xlink:href="https://github.com/dani-garcia/bitwarden_rs/blob/1.8.0/.env.template">the environment template file</link>.
> +      '';
> +      apply = config: config // optionalAttrs (config.webVaultEnabled && !(config ? webVaultFolder)) {

Oh, I suggested to flip this around like `optionalAttrs config.webVaultEnabled { ... } // config`. Is there a reason this didn't work? I'm pretty sure it should.
