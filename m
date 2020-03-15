From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed apparmor module issue #26463
Date: Sun, 15 Mar 2020 18:17:39 +0000
Message-ID: <82659.rc392698727@nixpkgs.nixlore.dev>
In-Reply-To: <82659.patch.e3b364f33456@nixpkgs.nixlore.dev>
References: <82659@nixpkgs.nixlore.dev> <82659.patch.e3b364f33456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82659#discussion_r392698727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -29,6 +39,577 @@ in
> [...]
> +        distro         = ubuntu-intrepid
> +        url            = http://apparmor.test.opensuse.org/backend/api
> +        preferred_user = ubuntu
> +
> +      ${cfg.extraLogConfig}
> +     '';
> +
> +     environment.etc."/apparmor/severity.db".text =

Same here, can we take this from apparmor directly?
