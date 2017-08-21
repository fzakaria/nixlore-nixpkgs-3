From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Mon, 21 Aug 2017 12:31:17 +0000
Message-ID: <9250.c323732211@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-323732211
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, lots of dotfiles can be [already](https://github.com/NixOS/nixpkgs/pull/25712) replaced by wrappers like:

```nix
{
  users.users.root.packages = [
    (pkgs.writeScriptBin "htop" ''
      #! ${pkgs.bash}/bin/bash
      export HTOPRC=${pkgs.writeText "htoprc" ...}
      exec ${pkgs.htop}/bin/htop "$@"
    '')
  ];
}
```

Downside of the wrapper approach:
- There might be applications that don't provide means to specify configuration. One could override `$HOME`, but then there might be applications that require `$HOME` for other stuff than configuration. (Personally, I haven't encountered any of these, yet.)
- Applications cannot write their configuration anymore, e.g. `htop` will just terminate without error and nothing changed.
