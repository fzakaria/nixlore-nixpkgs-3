From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Sun, 11 Nov 2018 11:01:40 +0000
Message-ID: <31358.rc232483173@nixpkgs.nixlore.dev>
In-Reply-To: <31358.rc151191198@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.rc151191198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r232483173
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -598,21 +573,38 @@ in {
> [...]
>          ln -fs ${pkgs.writeText "unicorn.rb" unicornConfig} ${cfg.statePath}/config/unicorn.rb
> 
>          chown -R ${cfg.user}:${cfg.group} ${cfg.statePath}/
>          chmod -R ug+rwX,o-rwx+X ${cfg.statePath}/
> 
> +        cat > ${cfg.statePath}/config/secrets.yml << EOF
> +        production:
> +          secret_key_base: $(cat "${cfg.secrets.secret}")

@domenkozar Do you still want `nonStorePath` for this PR?
