From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php package does not consider anymore /etc/php.d/xxx.ini
Date: Wed, 27 May 2020 17:31:09 +0000
Message-ID: <89011.c634821580@nixpkgs.nixlore.dev>
In-Reply-To: <89011@nixpkgs.nixlore.dev>
References: <89011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89011#issuecomment-634821580
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shyim does this satisfy your requirements:
```
environment.systemPackages =
  let
    php' = pkgs.php.buildEnv { extraConfig = "memory_limit = 2G"; };
  in [
    php'
    php'.packages.composer
  ];
```
