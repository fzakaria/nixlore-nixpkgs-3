From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Wed, 25 Dec 2019 18:15:43 +0000
Message-ID: <76185.rc361331203@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361321804@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361321804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361331203
X-GitHub-Login: pmiddend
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

Okay, I did exactly what you said, but I didn't adapt the steam part yet. It seems to work fine and feels more general than my hacky uinput solution. :)
