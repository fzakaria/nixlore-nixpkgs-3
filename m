From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: Implemented vrrp-instance track scripts and track interfaces
Date: Fri, 04 May 2018 06:50:02 +0000
Message-ID: <39671.rc186000785@nixpkgs.nixlore.dev>
In-Reply-To: <39671.patch.41d4bd29acbb@nixpkgs.nixlore.dev>
References: <39671@nixpkgs.nixlore.dev> <39671.patch.41d4bd29acbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39671#discussion_r186000785
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/vrrp-script-options.nix b/nixos/modules/services/networking/keepalived/vrrp-script-options.nix
> @@ -0,0 +1,64 @@
> [...]
> +      default = 5;
> +      description = "Seconds after which script is considered to have failed.";
> +    };
> +
> +    weight = mkOption {
> +      type = int;
> +      default = 0;
> +      description = "Following a failure, adjust the priority with this weight.";

I'd suggest "with" -> "by".
