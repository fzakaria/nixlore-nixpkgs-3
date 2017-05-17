From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Wed, 17 May 2017 15:57:47 +0000
Message-ID: <25610.rc117042695@nixpkgs.nixlore.dev>
In-Reply-To: <25610.patch.90c0f767630a@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.patch.90c0f767630a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117042695
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.user.services.kbfs = {
> +      description = "Keybase File System";
> +      requires = [ "keybase.service" ];

We should also have ```after = [ "keybase.service" ];``` although kbfs WILL still throw an error in the beginning because the keybase service isn't up.
