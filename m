From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Fri, 17 Nov 2017 07:06:56 +0000
Message-ID: <31075.rc151615229@nixpkgs.nixlore.dev>
In-Reply-To: <31075.rc151531611@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev> <31075.rc151531611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#discussion_r151615229
X-GitHub-Login: fusion809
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

Gave it a go, adding it to the wrapper.nix file, which is what I assume you mean, and I got the error:
```bash
/nix/store/iwxs4nwk80arwkvqdjqcy74r34wcg3wl-chroot-user:45:in `block in make_fcall': Invalid argument (Errno::EINVAL)
        from /nix/store/iwxs4nwk80arwkvqdjqcy74r34wcg3wl-chroot-user:115:in `<main>'
```
