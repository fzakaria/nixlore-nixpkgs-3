From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] horizon: 20190716 -> 1.0.0
Date: Sat, 23 Mar 2019 06:10:34 +0000
Message-ID: <56497.rc268383875@nixpkgs.nixlore.dev>
In-Reply-To: <56497.patch.3107ec755bf2@nixpkgs.nixlore.dev>
References: <56497@nixpkgs.nixlore.dev> <56497.patch.3107ec755bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56497#discussion_r268383875
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +	# Version in specific format, created by: "git log -1 --pretty="format:%h %ci %s"
> +	patchPhase = ''
> +		mkdir .git && touch .git/HEAD && touch .git/index
> +		echo "const char *gitversion = \"810fc8d 2019-02-27 00:05:27 +0100 fix some includes\";" > src/gitversion.cpp
> +	'';
> +
> +	buildInputs = [ pkgconfig sqlite libyamlcpp libuuid gnome3.gtkmm epoxy librsvg zeromq cppzmq glm libgit2 curl boost python3 opencascade ];

I think `pkgconfig` makes more sense as a native build input
