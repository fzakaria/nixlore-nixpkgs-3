From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 14.2.4 -> 14.2.5
Date: Thu, 09 Jan 2020 07:32:37 +0000
Message-ID: <77167.rc364590871@nixpkgs.nixlore.dev>
In-Reply-To: <77167.rc363641614@nixpkgs.nixlore.dev>
References: <77167@nixpkgs.nixlore.dev> <77167.rc363641614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77167#discussion_r364590871
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
> @@ -22,6 +22,8 @@ let
>    };
>    generateCephConfig = { daemonConfig }: {
>      enable = true;
> +    # 3 is the default, and we have only 2, so we get HEALTH_WARN
> +    extraConfig."osd pool default size" = "2";

Fixed.
