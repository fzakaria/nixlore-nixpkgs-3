From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Thu, 15 Jun 2017 20:50:48 +0000
Message-ID: <26073.rc122309895@nixpkgs.nixlore.dev>
In-Reply-To: <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122309895
X-GitHub-Login: joachifm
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

Note that this will cause install hooks to be skipped (you can run e..g, the post phase hook manually with `runHook postInstall`).
