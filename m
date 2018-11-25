From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Sun, 25 Nov 2018 17:15:25 +0000
Message-ID: <50979.rc236082015@nixpkgs.nixlore.dev>
In-Reply-To: <50979.rc236079318@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.rc236079318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236082015
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -93,52 +34,59 @@ in {
> [...]
> +            items = times;
> +          }
> +        ])
> +        ++
> +        [
> +          {
> +            assertion = oneOf mechanisms;
> +            message = "The transitions must be set via exactly one mechanism.";

Nothing bad, the manually set times will take precedence; but I thought if we had a chance to only allow configurations that follow the user's expectations and disallow ambiguous ones where we could that'd be a win.
