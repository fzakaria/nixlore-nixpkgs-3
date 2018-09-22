From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sat, 22 Sep 2018 17:08:32 +0000
Message-ID: <47059.rc219677161@nixpkgs.nixlore.dev>
In-Reply-To: <47059.patch.538d1a0e0e51@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev> <47059.patch.538d1a0e0e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#discussion_r219677161
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix b/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    sha256 = "070i8cyc4xi44j7pcdggpnhppchysmdj6i59vcnpy27rgkpgdwx6";
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      inherit sshfs openssl which;
> +      python3 = python3.withPackages [ python3.pkgs.pygobject3 ];

We will need to rely on shebang and running the [script](https://github.com/andyholmes/gnome-shell-extension-gsconnect/blob/e4be2356815cb9863f0c02776dae3c7235e2f3a5/src/service/components/folks.py) directly, instead of through [`python3`](https://github.com/andyholmes/gnome-shell-extension-gsconnect/blob/e4be2356815cb9863f0c02776dae3c7235e2f3a5/src/service/components/contacts.js#L285) to be able to use `wrapGAppsHook` on it. The [direct library use](https://github.com/andyholmes/gnome-shell-extension-gsconnect/blob/e4be2356815cb9863f0c02776dae3c7235e2f3a5/src/service/components/folks.py#L18) is also concerning.
