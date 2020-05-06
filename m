From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 06 May 2020 09:31:58 +0000
Message-ID: <86943.rc420659926@nixpkgs.nixlore.dev>
In-Reply-To: <86943.rc420626562@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.rc420626562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r420659926
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  patchPhase = ''
> +    substituteInPlace betterdiscordctl --replace "/opt" "${pkgs.discord}/opt"
> +  '';
> +
> +  installPhase = ''
> +    install -D betterdiscordctl $out/bin/betterdiscordctl

License not being included is fine. (Probably should strafe it over to ISC rather than MIT anyways.) README is more useful, but it's because I need to get off my ass and actually do the manpage for it, which would cover almost everything the README currently does. And then probably package up [mdoc-to-md](https://github.com/bb010g/mdoc-to-md) for Nixpkgs too, beyond whatever local Nix stuff I've got in the repo.
