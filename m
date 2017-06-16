From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Fri, 16 Jun 2017 19:37:34 +0000
Message-ID: <26073.rc122518316@nixpkgs.nixlore.dev>
In-Reply-To: <26073.rc122309895@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.rc122309895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122518316
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/piwik/default.nix b/pkgs/servers/web-apps/piwik/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      --replace "\$absolutePath = PIWIK_USER_PATH" "\$absolutePath = PIWIK_DOCUMENT_ROOT"
> +    cp ${./bootstrap.php} bootstrap.php
> +  '';
> +
> +  # TODO: Move more unnecessary files from share/, especially using PIWIK_INCLUDE_PATH.
> +  #       See https://forum.piwik.org/t/bootstrap-php/5926/10 and
> +  #       https://github.com/piwik/piwik/issues/11654#issuecomment-297730843
> +  installPhase = ''

I understand. I added runHook call for preInstall / postInstall as first / last commands of my installPhase, mirroring the default implementation I found in `pkgs/stdenv/generic/setup.sh`. From that file I assume there's no better way to overwrite / have a custom installPhase without having to call the hooks by hand, right?
