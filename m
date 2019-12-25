From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Wed, 25 Dec 2019 15:29:46 +0000
Message-ID: <76185.rc361322043@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361321804@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361321804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361322043
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/xow.nix b/nixos/modules/services/hardware/xow.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    users.groups.uinput = {};
> +
> +    services.udev.packages = lib.singleton (pkgs.writeTextFile {
> +      name = "xow-uinput-rules";
> +      destination = "/etc/udev/rules.d/99-uinput.rules";
> +      text = ''
> +        SUBSYSTEM=="misc", KERNEL=="uinput", MODE="0660", GROUP="uinput", OPTIONS+="static_node=uinput"

Related: https://github.com/NixOS/nixpkgs/issues/70471, ping @cdepillabout @nyanloutre @illegalprime
