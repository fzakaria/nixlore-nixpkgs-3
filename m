From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: add openFirewall setting
Date: Mon, 12 Nov 2018 06:21:10 +0000
Message-ID: <50256.rc232544352@nixpkgs.nixlore.dev>
In-Reply-To: <50256.patch.bc11a5dc2431@nixpkgs.nixlore.dev>
References: <50256@nixpkgs.nixlore.dev> <50256.patch.bc11a5dc2431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50256#discussion_r232544352
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -50,6 +53,13 @@ in {
>        default = false;
>        description = "Enable if there is a TLS terminating proxy in front of nextcloud.";
>      };
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;

I'm pretty sure we don't want `openFirewall` to default to `true`: sshd is the exception to the rule, and while it could make sense to provide the `openFirewall` option, having it defaulting to opening the firewall would be unexpected and potentially a source of security issues (because people wouldn't expect their nextcloud to be opened to the whole internet).
