From: "jparris" <jparris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Thu, 23 Mar 2017 16:00:36 +0000
Message-ID: <1455.c288767709@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-288767709
X-GitHub-Login: jparris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add another data point I was creating a default.nix to create a development environment for a personal project but when I add glib to buildInputs it breaks nix-shell.
```
ymir:kallitype$ nix-shell
bash: no match: /nix/store/49aq90waabmi8ljwzj065crywc96mc23-stdenv/share/gsettings-schemas/*/glib-2.0/schemas
ymir:kallitype$
```
Here's my default.nix
```
ymir:kallitype$ cat default.nix 
   with import <nixpkgs> {}; {
     stdEnv = stdenv.mkDerivation {
        name="foo";
        buildInputs = [ stdenv ncurses pkgconfig glib gnome3.gexiv2 ];
        LD_LIBRARY_PATH="${gnome3.gexiv2}/lib";
        LIBRARY_PATH="${gnome3.gexiv2}/lib";
     };
   }
```
