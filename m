From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Sun, 08 Apr 2018 13:24:34 +0000
Message-ID: <38586.rc179947644@nixpkgs.nixlore.dev>
In-Reply-To: <38586.r110286890@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.r110286890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179947644
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,195 @@
> [...]
> +    systemd.services.stubby = {
> +      description = "Stubby local DNS resolver";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        if [ ! -d ${stateDir} ]; then
> +          mkdir ${stateDir}
> +        fi

If you set the users home directory and `createHome = true` then you won't need this, the tmpfiles. and the `WorkingDirectory` attribute. Default permissions for a home directory are 700 though. Why did you use 750 with the root group? root can always read everything anyways.
