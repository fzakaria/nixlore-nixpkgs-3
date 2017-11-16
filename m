From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Thu, 16 Nov 2017 20:42:54 +0000
Message-ID: <31075.rc151531611@nixpkgs.nixlore.dev>
In-Reply-To: <31075.patch.66c373e0d93a@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev> <31075.patch.66c373e0d93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#discussion_r151531611
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape-launcher/wrapper.nix b/pkgs/games/runescape-launcher/wrapper.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildFHSUserEnv, runescape-launcher-runtime }:
> +
> +buildFHSUserEnv rec {
> +  name = "runescape-launcher-wrapper-${runescape-launcher-runtime.version}";
> +
> +  runScript = "${runescape-launcher-runtime}/bin/runescape-launcher";
> +

@fusion809 Could you add `profile = "export LD_DEBUG=libs";` here and show us output of `runescape-launcher`? I didn't want to do this initially because it's difficult to analyze but it could give us hints on what happens.
