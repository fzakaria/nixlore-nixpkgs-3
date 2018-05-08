From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plank: init at 0.11.4
Date: Tue, 08 May 2018 07:25:26 +0000
Message-ID: <40153.rc186638101@nixpkgs.nixlore.dev>
In-Reply-To: <40153.patch.4a30fc25228a@nixpkgs.nixlore.dev>
References: <40153@nixpkgs.nixlore.dev> <40153.patch.4a30fc25228a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40153#discussion_r186638101
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bamf/default.nix b/pkgs/development/libraries/bamf/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://launchpad.net/${pname}/0.5/${version}/+download/${name}.tar.gz";
> +    sha256 = "051vib8ndp09ph5bfwkgmzda94varzjafwxf6lqx7z1s8rd7n39l";
> +  };
> +
> +  propagatedBuildInputs = [glib gobjectIntrospection];

Why is it propagating here?
