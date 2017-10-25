From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add manual network configuration
Date: Wed, 25 Oct 2017 08:41:06 +0000
Message-ID: <30516.rc146788706@nixpkgs.nixlore.dev>
In-Reply-To: <30516.patch.2918f6a3f056@nixpkgs.nixlore.dev>
References: <30516@nixpkgs.nixlore.dev> <30516.patch.2918f6a3f056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30516#discussion_r146788706
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -70,6 +73,32 @@ in {
> [...]
> +                identity="user@example.com"
> +                password="secret"
> +              '';
> +              description = ''
> +                Use this option to configure advanced authentication methods like EAP.
> +                See wpa_supplicant.conf(5) for example configurations.
> +
> +                Mutually exclusive with <varname>psk</varname> and <varname>pskRaw</varname>.

Could you please add an assertion for this?
