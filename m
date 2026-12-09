From: "BlueDrink9" <BlueDrink9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Wed, 09 Dec 2026 19:28:34 +0000
Message-ID: <306159.c7563184435@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#issuecomment-7563184435
X-GitHub-Login: BlueDrink9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209192834.uIq3_6Fc_GBQsdx9JeNhtG4Q_1OlGVxZY4UfHlrxn9s@z>

> > swhkd now no longer requires `pkexec` after this [waycrate/swhkd#270](https://github.com/waycrate/swhkd/pull/270), so this PR needs to be updated
> 
> tried building it with help from https://github.com/nix-community/nix-init and was successful. both the server and daemon (with sudo) work as expected. not tested on darwin
> 
> ...
> 
> here is the derivation it produced, hope this helps!

That was incomplete; but this is working for me on fedora:

```nix
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  pkgs,
  udev,
  stdenv,
  ...
}:

rustPlatform.buildRustPackage rec {
  pname = "swhkd";
  version = "main";

  src = fetchFromGitHub {
    owner = "waycrate";
    repo = pname;
    rev = version;
    hash = "sha256-Q1EaYUfSMKkwKq+GfBDPIjfe4oS0rhwpPD1sS9nvKpI=";
  };

  cargoHash = "sha256-5gCTNUibgugGowY4T9UVJ763FrPPtOlk+FlVQkB1EWQ=";

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    udev
  ];

  meta = {
    description = "Sxhkd clone for Wayland (works on TTY and X11 too)";
    homepage = "https://github.com/waycrate/swhkd/tree/main";
    changelog = "https://github.com/waycrate/swhkd/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "swhkd";
  };
}

```

I installed with home manager and ran via
```sh
swhks &
sudo env -u XDG_RUNTIME_DIR "$(command -v swhkd)" -d
```
Unsetting the root runtime dir was needed for it to find the right socket.
