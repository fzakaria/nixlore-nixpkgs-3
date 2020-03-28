From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alsa-lib: 1.1.9 -> 1.2.2 and new alsa conf packages
Date: Sat, 28 Mar 2020 19:58:20 +0000
Message-ID: <83155.rc399703070@nixpkgs.nixlore.dev>
In-Reply-To: <83155.patch.f0a6dfcbdf78@nixpkgs.nixlore.dev>
References: <83155@nixpkgs.nixlore.dev> <83155.patch.f0a6dfcbdf78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83155#discussion_r399703070
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-topology-conf/default.nix b/pkgs/os-specific/linux/alsa-topology-conf/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    mkdir -p $out/share/alsa
> +    cp -r topology $out/share/alsa
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {

There is no `maintainer` here, maybe add yourself?
