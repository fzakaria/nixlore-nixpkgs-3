From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Mon, 27 May 2019 12:21:10 +0000
Message-ID: <62113.rc287769592@nixpkgs.nixlore.dev>
In-Reply-To: <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r287769592
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,114 @@
> [...]
> +#    users.groups.pixiecore = {};
> +
> +    systemd.services.pixiecore = {
> +      description = "Netboot server";
> +      after = [ "network.target"];
> +      wants = [ "network.target"];
> +      wantedBy = [ "multi-user.target"];
> +      preStart = ''

why is this here if it's empty?
