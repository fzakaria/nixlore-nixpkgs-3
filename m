From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Wed, 22 Nov 2017 10:12:42 +0000
Message-ID: <30330.c346304696@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#issuecomment-346304696
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok,I am trying to update home-manager but with the following `default.nix` i get only `error: file 'home-manager/home-manager/home-manager.nix' was not found in the Nix search path (add it using $NIX_PATH or -I)` when doing `home-manager switch`

```

{ bash, coreutils, less, stdenv, makeWrapper, fetchFromGitHub

  # Extra path to the Home Manager modules. If set then this path will
  # be tried before `$HOME/.config/nixpkgs/home-manager/modules` and
  # `$HOME/.nixpkgs/home-manager/modules`.
, modulesPath ? null
  # Extra path to Home Manager. If set then this path will be tried
  # before `$HOME/.config/nixpkgs/home-manager` and
  # `$HOME/.nixpkgs/home-manager`.
, confPath ? ""
}:

stdenv.mkDerivation rec {
  name = "home-manager-${version}";
  version = "2017-11-22";
  src = fetchFromGitHub{
    owner = "rycee";
    repo = "home-manager";
    rev = "3c875267afdac6348e5e7177df10364db8bb5edd";
    sha256 = "0wz73dsjpa4847n3j24lm7s9il622pgmhrqmjibzka9bk5wl4wzs";
  };
  nativeBuildInputs = [ makeWrapper ];
  dontBuild = true;

  installPhase = let
    dot = "${src}/home-manager/home-manager" ;
    mod = if modulesPath == null then "${src}/modules" else modulesPath;

  in ''
    install -v -D -m755 ${dot} $out/bin/home-manager

    substituteInPlace $out/bin/home-manager \
      --subst-var-by bash "${bash}" \
      --subst-var-by coreutils "${coreutils}" \
      --subst-var-by less "${less}" \
      --subst-var-by MODULES_PATH '${mod}:${dot}.nix' \
      --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"\
      --subst-var-by HOME_MANAGER_PATH '${confPath}'

  '';

  meta = with stdenv.lib; {
    description = "A user environment configurator";
    maintainers = with maintainers; [ rycee ];
    platforms = platforms.linux;
    license = licenses.mit;
  };
}
```
