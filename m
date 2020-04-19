From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 19 Apr 2020 20:23:32 +0000
Message-ID: <82920.rc410983766@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.be1b52db4fb9@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.be1b52db4fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r410983766
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/jitsi-meet/default.nix b/pkgs/servers/web-apps/jitsi-meet/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  installPhase = ''
> +    mkdir $out
> +    mv * $out/
> +  '';

we'd like to deprecate `phases`. Can you use `dont$Phase` flags?
