From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Fri, 29 Mar 2019 13:15:16 +0000
Message-ID: <54000.rc270402611@nixpkgs.nixlore.dev>
In-Reply-To: <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r270402611
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,160 @@
> [...]
> +    DAEMONIZE=0
> +    NO_HAVEGED=0
> +    WIFI_IFACE=${cfg.wifi-iface}
> +    INTERNET_IFACE=${cfg.internet-iface}
> +    SSID=${cfg.ssid}
> +    PASSPHRASE=${cfg.passphrase}
> +    USE_PSK=0
> +    ${cfg.extraConfig}

Now that I've opened NixOS/rfcs#42, I'm not so sure anymore about this anymore. Because once we introduce such hardcoded defaults and `extraConfig`, it's hard to go back. Consider using the approach in the RFC instead.
