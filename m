From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Tue, 09 May 2017 21:43:52 +0000
Message-ID: <25610.rc115610184@nixpkgs.nixlore.dev>
In-Reply-To: <25610.patch.90c0f767630a@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.patch.90c0f767630a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r115610184
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.user.services.kbfs = {
> +      description = "Keybase File System";
> +      path = [ "/run/wrappers" ];

I think this should be `/run/wrappers/bin` instead
