From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Thu, 21 Apr 2016 14:19:10 +0000
Message-ID: <14860.c212939207@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-212939207
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking some more about this, I think I can push all of this into
types. How does

```
whatever.enable = mkOption {
  type = types.service;
  default = true;
  description = "whatever service";
  package = whatever.package.default;
};

whatever.package = mkOption {
  type = types.package;
  default = literalPackage pkgs "pkgs.whatever";
  example = literalPackage pkgs "pkgs.whatever-alternative";
  packages = literalPackages pkgs [ "other" "options" ];
  description = "whatever service package";
};
```

look? We can probably even specify default defaults [sic!] in types if
desired. Then `mkOption` alone would be sufficient and we could throw
away `mkEnableOption` and all the others.

@edolstra?
