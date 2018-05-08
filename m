From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plank: init at 0.11.4
Date: Tue, 08 May 2018 19:53:57 +0000
Message-ID: <40153.rc186847516@nixpkgs.nixlore.dev>
In-Reply-To: <40153.rc186638101@nixpkgs.nixlore.dev>
References: <40153@nixpkgs.nixlore.dev> <40153.rc186638101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40153#discussion_r186847516
X-GitHub-Login: davidak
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

i just copied it from some other package and it worked. changed

after moving them the build of plank fails:

```
error: Package `gee-0.8' not found in specified Vala API directories or GObject-Introspection GIR directories
error: Package `Dbusmenu-0.4' not found in specified Vala API directories or GObject-Introspection GIR directories
error: Package `DbusmenuGtk3-0.4' not found in specified Vala API directories or GObject-Introspection GIR directories
Compilation failed: 3 error(s), 0 warning(s)
```
i had to add `gobjectIntrospection` as a dependency. is it better that way than propagating it?
