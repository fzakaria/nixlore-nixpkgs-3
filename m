From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conkeror broken
Date: Wed, 22 Jun 2016 16:48:22 +0000
Message-ID: <16320.c227805355@nixpkgs.nixlore.dev>
In-Reply-To: <16320@nixpkgs.nixlore.dev>
References: <16320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16320#issuecomment-227805355
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@womfoo confirm:

``` nix
      conkeror-unwrapped = pkgs.stdenv.lib.overrideDerivation pkgs.conkeror-unwrapped (attrs: rec {
        version = "1.0.3";
        src = fetchgit {
          url = "git://repo.or.cz/conkeror.git";
          rev = "refs/tags/${version}";
          sha256 = "06fhfk8km3gd1lc19543zn0c71zfbn8wsalinvm1dbgi724f52pd";
        };
      });
```

Fix the issue. (your changes not in unstable yet). Thank you!
