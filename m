From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 22 Dec 2026 19:16:26 +0000
Message-ID: <603760.rc5022595453@nixpkgs.nixlore.dev>
In-Reply-To: <603760.rc4993899838@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.rc4993899838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5022595453
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -196,6 +270,75 @@ in
> [...]
> +          { "/etc/dropbear/dropbear_rsa_host_key" =
> +              ./secret-dropbear-key;
> +          }
> +        '';
> +      };
> +
> +      key = mkOption {
> +        default = null;

I'd rather go for `auto-initrd` right now on unstable as it's unstable, if people yells at us, let's switch back to `null`, I agree with most of your intuition, I feel like we need to collect real world feedback.
