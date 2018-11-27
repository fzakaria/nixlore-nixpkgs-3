From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Tue, 27 Nov 2018 19:25:34 +0000
Message-ID: <50979.rc236811421@nixpkgs.nixlore.dev>
In-Reply-To: <50979.rc236079065@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.rc236079065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236811421
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -93,52 +34,59 @@ in {
> [...]
> +        (map together [
> +          {
> +            names = "Latitude and longitude";
> +            items = coordinates;
> +          }
> +          {
> +            names = "Time of dawn and time of dusk";
> +            items = times;

Yes, looking at the source of redshift it will throw an error if that is not the case, unfortunately.
