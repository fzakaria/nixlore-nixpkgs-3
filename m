From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 06 May 2020 11:17:33 +0000
Message-ID: <86943.rc420713874@nixpkgs.nixlore.dev>
In-Reply-To: <86943.rc420626562@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.rc420626562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r420713874
X-GitHub-Login: IvarWithoutBones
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

I'll install the readme to `$out/share/doc/betterdiscordctl/`, might as well. Should indeed switch over to manpages when those become available.
