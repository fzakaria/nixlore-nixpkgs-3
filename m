From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 14.2.4 -> 14.2.5
Date: Tue, 07 Jan 2020 08:42:45 +0000
Message-ID: <77167.rc363641614@nixpkgs.nixlore.dev>
In-Reply-To: <77167.patch.59233d67b1ff@nixpkgs.nixlore.dev>
References: <77167@nixpkgs.nixlore.dev> <77167.patch.59233d67b1ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77167#discussion_r363641614
X-GitHub-Login: flokli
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

We might just want to increase the number of OSDs, by providing another VM for it.
