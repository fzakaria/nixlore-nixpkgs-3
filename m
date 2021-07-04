From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install xonsh modules
Date: Sun, 04 Jul 2021 20:12:39 +0000
Message-ID: <75786.c873654103@nixpkgs.nixlore.dev>
In-Reply-To: <75786@nixpkgs.nixlore.dev>
References: <75786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75786#issuecomment-873654103
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I'm currently using xonsh like this in my configuration:
```
{ config, lib, pkgs, ... }: let

  mach-nix = import (builtins.fetchGit {
    url = "https://github.com/DavHau/mach-nix/";
    ref = "refs/tags/3.3.0";
  }) {
    pkgs = pkgs;
  };

  pyenv = mach-nix.mkPython {
    requirements = ''
      xontrib-sh
      xxh-xxh
    '';
  };

  xonshrc = pkgs.writeText "xonshrc" ''
    $PROMPT = '{BOLD_GREEN}{user}@{hostname}{BOLD_BLUE} {cwd}{NO_COLOR}> '
    $XONSH_COLOR_STYLE = 'rrt'
    xontrib load sh
  '';

  xonsh_with_plugins = pkgs.xonsh.overrideAttrs (old: {
    propagatedBuildInputs = old.propagatedBuildInputs ++ pyenv.python.pkgs.selectPkgs pyenv.python.pkgs;
  });


in {
  environment.variables.XONSHRC = builtins.toString xonshrc;
  environment.systemPackages = [
    xonsh_with_plugins
  ];
}
```
this works for me and I can install any plugins/python lib that way
