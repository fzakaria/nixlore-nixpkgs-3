From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Thu, 09 Jan 2020 15:46:46 +0000
Message-ID: <76861.c572620231@nixpkgs.nixlore.dev>
In-Reply-To: <76861@nixpkgs.nixlore.dev>
References: <76861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861#issuecomment-572620231
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It allows e.g.

```nix
some-submodule = mkMerge [
  ./some-module.nix
  (mkIf some-condition ./other-module.nix)
]
```

instead of

```nix
some-submodule = mkMerge [
  { imports = [ ./some-module.nix ]; }
  (mkIf some-condition { imports = [ ./other-module.nix ]; })
]
```

It's not *that* big of a benefit, but I don't think we should not allow that just because of a slight inconvenience with the `either` type in a very special case.
