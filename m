From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Fri, 17 Jan 2020 10:36:23 +0000
Message-ID: <77734.rc367870135@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r367870135
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/onedrive.nix b/nixos/modules/programs/onedrive.nix
> @@ -0,0 +1,73 @@
> [...]
> +		map
> +			( st:{ name = st; value = st + ".target" ; } )
> +			systemdTargetList
> +	);
> +
> +
> +in {
> +  options.programs.onedrive = {

Feels strange to have this service under `programs.onedrive` when the package is under `networking`.

I think it would be better off if this was `options.services.onedrive` and the file was moved to `nixos/modules/services/networking/onedrive.nix` like Syncthing etc. As per my PR #77854.
