From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: add openFirewall setting
Date: Mon, 12 Nov 2018 06:24:09 +0000
Message-ID: <50256.rc232544749@nixpkgs.nixlore.dev>
In-Reply-To: <50256.patch.bc11a5dc2431@nixpkgs.nixlore.dev>
References: <50256@nixpkgs.nixlore.dev> <50256.patch.bc11a5dc2431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50256#discussion_r232544749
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

I think this may be better placed in `services.nginx`, as it would open the firewall for all of `nginx`, and not only for `opensmtpd`.
