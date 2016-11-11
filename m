From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cjdns: Improving systemd unit description
Date: Fri, 11 Nov 2016 20:48:54 +0000
Message-ID: <20177.rc87656256@nixpkgs.nixlore.dev>
In-Reply-To: <20177.rc87500033@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev> <20177.rc87500033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177#discussion_r87656256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -241,10 +258,13 @@ in
>                  | ${pkg}/bin/cjdroute
>           ''
>        );
> -
> +      
> +      onFailure = ["cjdns-restart.service"];

From understanding this is the job of `Restart = "always";`, which does the same, right?
