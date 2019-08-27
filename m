From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayback_machine_downloader: init at 2.2.1
Date: Tue, 27 Aug 2019 07:12:14 +0000
Message-ID: <67533.rc317925016@nixpkgs.nixlore.dev>
In-Reply-To: <67533.patch.0cad45b8511b@nixpkgs.nixlore.dev>
References: <67533@nixpkgs.nixlore.dev> <67533.patch.0cad45b8511b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67533#discussion_r317925016
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wayback_machine_downloader/default.nix b/pkgs/applications/networking/wayback_machine_downloader/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  pname = "wayback_machine_downloader";
> +  exes = [ "wayback_machine_downloader" ];
> +  gemdir = ./.;
> +
> +  passthru.updateScript = bundlerUpdateScript "wayback_machine_downloader";
> +
> +  meta = with lib; {
> +    description =

`description` should not end with a full stop
