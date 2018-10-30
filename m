From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Tue, 30 Oct 2018 20:12:23 +0000
Message-ID: <47059.rc229467835@nixpkgs.nixlore.dev>
In-Reply-To: <47059.patch.3a16083fe077@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev> <47059.patch.3a16083fe077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#discussion_r229467835
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/nautilus-python/default.nix b/pkgs/desktops/gnome-3/misc/nautilus-python/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  name = "nautilus-python-${version}";
> +  version = "1.2.2";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "nautilus-python";
> +    rev = "44224fac32d2d5284956b55ecd884fdfcb1bec4e";

You could use `NAUTILUS_PYTHON_${stdenv.lib.replaceChars ["."] ["_"] version}` but it is better to use `fetchurl` with `mirror://gnome`:

https://github.com/NixOS/nixpkgs/blob/c3a1c0008baf467886806cd00430de7a9fe89d06/pkgs/desktops/gnome-3/core/nautilus/default.nix#L11-L14
