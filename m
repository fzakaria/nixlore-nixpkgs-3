From: "konstantinous" <konstantinous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Wed, 09 Oct 2019 19:37:43 +0000
Message-ID: <70754.rc333196262@nixpkgs.nixlore.dev>
In-Reply-To: <70754.rc332921937@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.rc332921937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r333196262
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/signon-kwallet-extension.nix b/pkgs/applications/kde/signon-kwallet-extension.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +mkDerivation rec {
> +
> +  name = "signon-kwallet-extension";
> +
> +  preConfigure = ''
> +    # mock signond plugins dir
> +    sed 's/set(SIGNONEXTENSION_PLUGINDIR ''${_pkgconfig_invoke_result})/set(SIGNONEXTENSION_PLUGINDIR lib\/signon\/extensions )/g' -i cmake/modules/FindSignOnExtension.cmake

Fixed
