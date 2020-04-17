From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 07:30:16 +0000
Message-ID: <70754.rc410042251@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.70a76f4a95db@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.70a76f4a95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410042251
X-GitHub-Login: rnhmjoj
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
> +    substituteInPlace cmake/modules/FindSignOnExtension.cmake --replace 'set(SIGNONEXTENSION_PLUGINDIR ''${_pkgconfig_invoke_result})' 'set(SIGNONEXTENSION_PLUGINDIR lib/signon/extensions)'

Can you break this line? There is no general policy on line lengths in nixpkgs but trying to keep it under 80 characters makes the diffs more readable.
