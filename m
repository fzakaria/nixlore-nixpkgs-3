From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: Implemented vrrp-instance track scripts and track interfaces
Date: Fri, 04 May 2018 06:52:59 +0000
Message-ID: <39671.rc186001188@nixpkgs.nixlore.dev>
In-Reply-To: <39671.patch.41d4bd29acbb@nixpkgs.nixlore.dev>
References: <39671@nixpkgs.nixlore.dev> <39671.patch.41d4bd29acbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39671#discussion_r186001188
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/vrrp-script-options.nix b/nixos/modules/services/networking/keepalived/vrrp-script-options.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    execUser = mkOption {
> +      type = str;
> +      default = "keepalived_script";
> +      description = "Name of user to run the script under.";
> +    };
> +
> +    execGroup = mkOption {

If we change `execUser` -> `user`, then this one should be called `group`.
