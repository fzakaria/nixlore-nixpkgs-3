From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 18:52:49 +0000
Message-ID: <72860.rc343267246@nixpkgs.nixlore.dev>
In-Reply-To: <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r343267246
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +let
> +
> +  callInstalledTest = pkgs.newScope { inherit makeInstalledTest; };
> +
> +  makeInstalledTest =
> +    { tested               # Package to test. Needs to have an installedTests output
> +    , testConfig ? {}      # Config to inject into machine
> +    , extraTestScript ? "" # Test script snippet to inject before gnome-desktop-testing-runnner begins

For me the `extraTestScript` evokes something to be added at the end like `extraConfig` commonly used in NixOS modules. It might make sense to include `init` in the name.
