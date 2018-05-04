From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: Implemented vrrp-instance track scripts and track interfaces
Date: Fri, 04 May 2018 06:52:37 +0000
Message-ID: <39671.rc186001142@nixpkgs.nixlore.dev>
In-Reply-To: <39671.patch.41d4bd29acbb@nixpkgs.nixlore.dev>
References: <39671@nixpkgs.nixlore.dev> <39671.patch.41d4bd29acbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39671#discussion_r186001142
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/vrrp-script-options.nix b/nixos/modules/services/networking/keepalived/vrrp-script-options.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    fall = mkOption {
> +      type = int;
> +      default = 3;
> +      description = "Required number of failures for KO transition.";
> +    };
> +
> +    execUser = mkOption {

I too think that `execUser` would be a better name for this parameter, but the keepalived.conf file uses `user`. I wonder if it'd be better to stick as close to the original parameters as possible... would be happy to have your opinion on that.
