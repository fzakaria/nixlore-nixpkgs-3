From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Wed, 15 Nov 2017 17:08:34 +0000
Message-ID: <31358.rc151191198@nixpkgs.nixlore.dev>
In-Reply-To: <31358.patch.f2fb706d19a7@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.patch.f2fb706d19a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r151191198
X-GitHub-Login: domenkozar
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

Does this really prevent store path being created? I think you should do:

```
nix-repl> "${toString ./timeout.txt}"
"/home/ielectric/timeout.txt"

```
instead of

```
nix-repl> "${./timeout.txt}"
"/nix/store/qvggx3asvcz26r9wpclpy67f0k5zryg6-timeout.txt"
```
