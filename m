From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: 2.48 -> 2.55 (and add options)
Date: Mon, 23 Mar 2020 17:23:24 +0000
Message-ID: <83114.rc396623650@nixpkgs.nixlore.dev>
In-Reply-To: <83114.patch.1f86f1ad53a8@nixpkgs.nixlore.dev>
References: <83114@nixpkgs.nixlore.dev> <83114.patch.1f86f1ad53a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83114#discussion_r396623650
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/gwyddion/default.nix b/pkgs/applications/science/chemistry/gwyddion/default.nix
> @@ -1,17 +1,67 @@
> [...]
> +    optional libxml2Support libxml2 ++
> +    optional libwebpSupport libwebp ++
> +    optional zlibSupport zlib ++
> +    optional libuniqueSupport libunique ++
> +    optional libzipSupport libzip;
> +
> +  propagatedBuildInputs = with stdenv.lib;
> +    optionals pythonSupport [pygtk pygobject2 python gnome2.gtksourceview];

```suggestion
    optionals pythonSupport [ pygtk pygobject2 python gnome2.gtksourceview ];
```
