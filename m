From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscripten
Date: Wed, 25 May 2016 01:44:05 +0000
Message-ID: <15636.c221451650@nixpkgs.nixlore.dev>
In-Reply-To: <15636@nixpkgs.nixlore.dev>
References: <15636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15636#issuecomment-221451650
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer funny as it sometimes, is you pointed me exactly to the right place to find the solution! thanks very much. took me 3 days to figure a way to build this software on NixOS without manual fiddling.

# solution

`export EMCONFIGURE_JS=2` 

before 

`emconfigure ../libxml2/configure --with-http=no --with-ftp=no --with-python=no --with-threads=no`

the xml.js unit test shows that the code runs out of the box! **yay**

# EMCONFIGURE_JS documentation

https://github.com/kripken/emscripten/blame/07b87426f898d6e9c677db291d9088c839197291/emcc.py#L192

```

  # Whether we fake configure tests using clang - the local, native compiler - or not. if not we generate JS and use node with a shebang
Beither approach is perfect, you can try both, but may need to edit configure scripts in some cases
By default we configure in js, which can break on local filesystem access, etc., but is otherwise accurate so we
disable this if we think we have to. A value of '2' here will force JS checks in all cases. In summary:
0 - use native compilation for configure checks
1 - use js when we think it will work
2 - always use js for configure checks
use_js = int(os.environ.get('EMCONFIGURE_JS') or 1)

```

yet i have to find out if this solution really makes me happy. more interesting is, can this be applied to other projects as nix-instantiate, which was used for the **tour of nix** at https://nixcloud.io/tour, also. if so i would really consider releasing the source code but until now it used to be a very huge mess to get things working and byond anything i would want to document.
