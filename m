From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 15:00:29 +0000
Message-ID: <42325.rc197167126@nixpkgs.nixlore.dev>
In-Reply-To: <42325.rc197141203@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.rc197141203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197167126
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tepl/default.nix b/pkgs/development/libraries/tepl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    url = "mirror://gnome/sources/${pname}/${gnome3.versionBranch version}/${pname}-${version}.tar.xz";
> +    sha256 = "13kflywpc6iyfpc9baaa54in5vzn4p7i3dh9pr2ival2nkxfnkp2";
> +  };
> +
> +  passthru.updateScript = gnome3.updateScript { packageName = pname; };
> +
> +  nativeBuildInputs = [
> +    amtk

The difference occurs during [cross-compilation](https://nixos.org/nixpkgs/manual/#chap-cross). `nativeBuildInputs` use the architecture of the builder (build platform), while `buildInputs` use the architecture of the host platform (the one the resulting program will be run). That means programs run during build (build managers, compilers, asset generators) need to go to `nativeBuildInputs`.
