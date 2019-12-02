From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fail2ban: 0.10.5 -> 0.11.1
Date: Mon, 02 Dec 2019 07:10:16 +0000
Message-ID: <67931.rc352444587@nixpkgs.nixlore.dev>
In-Reply-To: <67931.patch.96e2669114ce@nixpkgs.nixlore.dev>
References: <67931@nixpkgs.nixlore.dev> <67931.patch.96e2669114ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67931#discussion_r352444587
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -65,88 +132,88 @@ in
> [...]
> +
> +    environment.etc = {
> +      "fail2ban/fail2ban.local".source = fail2banConf;
> +      "fail2ban/jail.local".source = jailConf;
> +      "fail2ban/fail2ban.conf".source = "${cfg.package}/etc/fail2ban/fail2ban.conf";
> +      "fail2ban/jail.conf".source = "${cfg.package}/etc/fail2ban/jail.conf";
> +      "fail2ban/paths-common.conf".source = "${cfg.package}/etc/fail2ban/paths-common.conf";
> +      "fail2ban/paths-debian.conf".source = "${cfg.package}/etc/fail2ban/paths-debian.conf";

I'm not sure paths-debian is applicable to NixOS
