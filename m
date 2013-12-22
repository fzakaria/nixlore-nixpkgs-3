From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager-applet: re-do schema generation
Date: Sun, 22 Dec 2013 21:11:09 +0000
Message-ID: <1391.c31096047@nixpkgs.nixlore.dev>
In-Reply-To: <1391@nixpkgs.nixlore.dev>
References: <1391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1391#issuecomment-31096047
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've got a good workaround: decreasing the priority of nm-applet, like in adding (lowPrio networkmanagerapplet) to systemPackages leads to a working solution.

the problem is simple:
during installation nm-applet compiles all its schema definitions into a $out/share/glib-2.0/schema/gschemas.compiled file. when running nm-applet. it consults every $XDG_DATA_DIRS/glib-2.0/schema/gschemas.compiled file and looks for nm-applet schemas. as XDG_DATA_DIRS is set from the wrapper this works like intended.

but well, as the name is always the same and share/glib-2.0/schema is exported into the environment. it's all set for collisions. so i see three solutions:
1. the schema should not be exported. perhaps it's possible to switch off linking it into the environment. but i don't know how to achieve this in the nix expression.
2. move the schema into some other directory share2/glib-2.0/schema, which is not exported. but this is definitely a hack.
3. drop the xdg_data_dirs wrapper, remove the compiled schema and compile all the schemas only in the environment. (there is a script in place, which does this for the system environment in nixos already)

i want to go with 1, but i need to know how to stop nix linking files into the environment.
