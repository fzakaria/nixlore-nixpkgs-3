From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Thu, 13 Jul 2017 16:23:28 +0000
Message-ID: <27311.rc127264375@nixpkgs.nixlore.dev>
In-Reply-To: <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r127264375
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix b/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix
> @@ -0,0 +1,149 @@
> [...]
> +    substitute ./tools/dringctrl/dringctrl.py $out/dringctrl/dringctrl.py \
> +      --replace '#!/usr/bin/env python3' "#!${myPython}/bin/python3"
> +    chmod +x $out/dringctrl/dringctrl.py
> +    ln -s $out/dringctrl/dringctrl.py $out/bin/dringctrl.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "a Voice-over-IP software phone";

Please capitalize `description`
