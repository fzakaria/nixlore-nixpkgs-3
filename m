From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 15:03:30 +0000
Message-ID: <83234.rc397223193@nixpkgs.nixlore.dev>
In-Reply-To: <83234.rc397219060@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev> <83234.rc397219060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#discussion_r397223193
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -1,6 +1,28 @@
> [...]
> +
> +  unsupportedDeviceIds = lib.filterAttrs (name: value:
> +    !(lib.hasAttr name supportedDeviceIds)
> +  ) deviceIds;
> +
>    quartus = stdenv.mkDerivation rec {
>      version = "19.1.0.670";
>      pname = "quartus-prime-lite";

But then, the `desktopItem`'s `name` attribute should be still `quartus-prime-lite`.
