From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firewall: Add support for arbitrary rules for input, output and forward
Date: Sun, 12 Feb 2017 00:25:09 +0000
Message-ID: <12940.rc100680187@nixpkgs.nixlore.dev>
In-Reply-To: <12940.patch.666b0b20d5ed@nixpkgs.nixlore.dev>
References: <12940@nixpkgs.nixlore.dev> <12940.patch.666b0b20d5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12940#discussion_r100680187
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -64,12 +86,18 @@ let
> [...]
>      # firewall would be atomic.  Apparently that's possible
>      # with iptables-restore.
> -    ip46tables -D INPUT -j nixos-fw 2> /dev/null || true
> -    for chain in nixos-fw nixos-fw-accept nixos-fw-log-refuse nixos-fw-refuse; do
> +    ip46tables -D INPUT -j nixos-fw-input 2> /dev/null || true
> +    ip46tables -D OUTPUT -j nixos-fw-output 2> /dev/null || true
> +    ip46tables -D FORWARD -j nixos-fw-forward 2> /dev/null || true
> +    for chain in nixos-fw nixos-fw-accept nixos-fw-input nixos-fw-output nixos-fw-forward nixos-fw-accept nixos-fw-log-refuse nixos-fw-refuse __invalid_chain__ FW_REFUSE; do

- `nixos-fw-accept` appears twice
- You can drop `FW_REFUSE` (see 460b43dbfe8f21253637be350eb1ef1d586eaf5e (was after your PR))
- I don't really like the following name: `__invalid_chain__` (that's just my personal opinion tho)
