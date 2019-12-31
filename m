From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bandwhich: init at 0.6.0
Date: Tue, 31 Dec 2019 12:14:46 +0000
Message-ID: <76689.rc362205262@nixpkgs.nixlore.dev>
In-Reply-To: <76689.patch.1a477dc8954f@nixpkgs.nixlore.dev>
References: <76689@nixpkgs.nixlore.dev> <76689.patch.1a477dc8954f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76689#discussion_r362205262
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bandwhich.nix b/nixos/modules/programs/bandwhich.nix
> @@ -0,0 +1,29 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [ bandwhich ];
> +    security.wrappers.bandwhich = {
> +      source = "${pkgs.bandwhich}/bin/bandwhich";
> +      capabilities = "cap_net_raw,cap_net_admin+ep";

What does the `+ep` mean here?
