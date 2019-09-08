From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3status: 2.12 -> 2.13
Date: Sun, 08 Sep 2019 05:55:11 +0000
Message-ID: <68289.rc321992657@nixpkgs.nixlore.dev>
In-Reply-To: <68289.patch.b553faa2a6c6@nixpkgs.nixlore.dev>
References: <68289@nixpkgs.nixlore.dev> <68289.patch.b553faa2a6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68289#discussion_r321992657
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/status.nix b/pkgs/applications/window-managers/i3/status.nix
> @@ -1,19 +1,23 @@
> [...]
>  
> +  # This hack is needed because for unknown reasons configure generates a broken makefile on the 2.13 release under nixos
> +  preBuild = ''
> +    sed -i -e 's/\$(TEST_LOGS) \$(TEST_LOGS/\$(TEST_LOGS)/g' Makefile
> +  '';
> +
>    meta = {
>      description = "A tiling window manager";

wrong description.
