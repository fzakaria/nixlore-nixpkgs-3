From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: init at 0.1.7
Date: Thu, 05 Oct 2017 07:40:38 +0000
Message-ID: <30105.rc142867413@nixpkgs.nixlore.dev>
In-Reply-To: <30105.patch.b82fbeef683a@nixpkgs.nixlore.dev>
References: <30105@nixpkgs.nixlore.dev> <30105.patch.b82fbeef683a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30105#discussion_r142867413
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +
> +  checkPhase = "ctest";
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(

The following two lines are already part of [wrapGAppsHook](https://github.com/NixOS/nixpkgs/blob/b14db2cddfb054c0ff46523fa95ba56153b230e0/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh).
