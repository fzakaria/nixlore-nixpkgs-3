From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 10:32:08 +0000
Message-ID: <72889.rc345127137@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc343187347@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc343187347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345127137
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> [...]
> +      description = "Lorri Daemon";
> +      requires = [ "${socketUnit}.socket" ];
> +      after = [ "${socketUnit}.socket" ];
> +      path = with pkgs; [ nix gnutar gzip ];
> +      environment = {
> +        # lorri is not yet stable.
> +        RUST_BACKTRACE = "full";
> +        RUST_LOG = "warn";

we probably shouldn't set this explicitly, but use upstreams definition of a sane daemon default log level.
