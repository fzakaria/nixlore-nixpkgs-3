From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 13:46:42 +0000
Message-ID: <54425.rc250610202@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc250303708@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc250303708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250610202
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sr-ht/meta.nix b/nixos/modules/services/misc/sr-ht/meta.nix
> @@ -0,0 +1,274 @@
> [...]
> +      after = [ "network.target" ];
> +      # after = [ "postgresql.service" "network.target" ];
> +      # requires = [ "postgresql.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      description = "meta.sr.ht website service";
> +      path = with pkgs; [ python36Packages.gunicorn ];
> +      environment.PYTHONPATH = builtins.concatStringsSep ":" (with pkgs.python36Packages; [

https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250533104
