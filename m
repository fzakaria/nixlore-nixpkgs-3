From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Wed, 09 Oct 2019 09:45:09 +0000
Message-ID: <70754.rc332921937@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.70a76f4a95db@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.70a76f4a95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r332921937
X-GitHub-Login: ttuegel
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

If you're replacing text verbatim (not using a regular expression) it's preferred to use [substituteInPlace](https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions) because `sed` does not fail if there are no matches.
