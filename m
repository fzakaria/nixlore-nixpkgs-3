From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 15:38:56 +0000
Message-ID: <80931.rc383958526@nixpkgs.nixlore.dev>
In-Reply-To: <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383958526
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postPatch =
> +    "substituteInPlace ../systemd/smartdns.service --replace /usr/bin/smartdns $out/bin/smartdns";
> +
> +  sourceRoot = "source/src";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 ../systemd/smartdns.service $out/etc/systemd/system/smartdns.service

There actually seems to be an install script. Would using `./install -i --prefix $out` not work?
