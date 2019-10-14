From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Mon, 14 Oct 2019 12:12:47 +0000
Message-ID: <71095.rc334450857@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334442350@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334442350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334450857
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,60 +1,94 @@
> [...]
> +        wrapQtApp ${placeholder f}/bin/${binary}
> +      '')) + ''
> +      ln -sf ${placeholder (head enabledFlavors)}/bin/pinentry-${flavorInfo.${head enabledFlavors}.bin} $out/bin/pinentry
> +    '';
> +
> +  outputs = [ "out" ] ++ enabledFlavors;
> +
> +  passthru = { flavors = enabledFlavors; };

because `pinentry.flavors.foo` sounds nicer than `pinentry.enabledFlavors.foo` IMHO ;-)
