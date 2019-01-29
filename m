From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh.syntaxHighlighting: add option to customize styles
Date: Tue, 29 Jan 2019 17:24:19 +0000
Message-ID: <53245.r197682085@nixpkgs.nixlore.dev>
In-Reply-To: <53245@nixpkgs.nixlore.dev>
References: <53245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53245#pullrequestreview-197682085
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested functionality with `nixos-shell` and `config`, sane defaults and examples
```nix
{ pkgs, ...}: {
  programs.zsh = {
    enable = true;
    syntaxHighlighting = {
      enable = true;
      styles = {
        alias = "fg=magenta,bold";
      };
    };
  };
  users.users.test = {
    initialPassword = "lol";
    isNormalUser = true;
    shell = "/run/current-system/sw/bin/zsh";
  };
}
```

Reviewed-by: makefu <makefu@users.noreply.github.com>
