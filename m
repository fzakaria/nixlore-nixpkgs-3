From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: let an unprivileged wpa_supplicant send it signals
Date: Sun, 20 Dec 2026 17:58:54 +0000
Message-ID: <605052.rc4994267632@nixpkgs.nixlore.dev>
In-Reply-To: <605052.patch.10d6d934d83d@nixpkgs.nixlore.dev>
References: <605052@nixpkgs.nixlore.dev> <605052.patch.10d6d934d83d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605052#discussion_r4994267632
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
> @@ -321,6 +321,66 @@ in
>      '';
>    };
>  
> +  # Test that NetworkManager learns about the Wi-Fi Direct peers found by the daemon

Shouldn't this test be in nixos/tests/networking/networkmanager.nix? It's not anything from the `networking.wireless` module.
