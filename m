From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Tue, 27 Nov 2018 19:23:32 +0000
Message-ID: <50979.rc236810599@nixpkgs.nixlore.dev>
In-Reply-To: <50979.rc236079178@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.rc236079178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236810599
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -93,52 +34,59 @@ in {
> [...]
> +        ++
> +        [
> +          {
> +            assertion = oneOf mechanisms;
> +            message = "The transitions must be set via exactly one mechanism.";
> +          }
> +          {
> +            assertion = if manualLocationProvider then (allThe coordinates) else (no coordinates);

I avoided using an implication because when a different location provider is chosen it does not make sense to have any coordinates set.
