From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PBIS AD login integration
Date: Mon, 27 Jan 2020 06:25:37 +0000
Message-ID: <78351.rc371076732@nixpkgs.nixlore.dev>
In-Reply-To: <78351.rc370931405@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev> <78351.rc370931405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351#discussion_r371076732
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pbis.nix b/nixos/modules/services/security/pbis.nix
> @@ -0,0 +1,148 @@
> [...]
> +      after = [ "network-online.target" "nscd.service" ];
> +      requires = [ "network-online.target" "nscd.service" ];
> +      wants = [ "nss-user-lookup.target" ];
> +      restartTriggers = [ config.environment.etc."nscd.conf".source ];
> +
> +      script = ''
> +        set -x
> +        # This is evil but I could not find any workaround that

Less likely, as they are busy and cannot update their bundled dependencies even.
Instead, made `/opt/pbis` private to the service.
