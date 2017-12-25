From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update vdirsyncer
Date: Mon, 25 Dec 2017 15:28:58 +0000
Message-ID: <33052.rc158648277@nixpkgs.nixlore.dev>
In-Reply-To: <33052.patch.adc045e5bb45@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev> <33052.patch.adc045e5bb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052#discussion_r158648277
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
> @@ -20,6 +20,10 @@ pythonPackages.buildPythonApplication rec {
>      requests
>      requests_oauthlib # required for google oauth sync
>      atomicwrites
> +    milksnake
> +
> +    pkgs.cargo
> +    pkgs.rustc

Please import cargo and rustc without relying on `pkgs`. This is needed for `vdirsyncer.override {}` to work.
