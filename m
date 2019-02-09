From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/php: init new php module for command line usage
Date: Sat, 09 Feb 2019 19:45:31 +0000
Message-ID: <55460.c462073602@nixpkgs.nixlore.dev>
In-Reply-To: <55460@nixpkgs.nixlore.dev>
References: <55460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55460#issuecomment-462073602
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just out of interest: wouldn't it make more sense to solve this on a package-level?

So basically something like this:

``` nix
php.override {
  config = writeText "php.ini" ''
    ; php cfg
  '';
}
```

At least this is (more or less) what I'm currently doing for me PHP installation: https://gitlab.com/Ma27/nixexprs/blob/master/pkgs/php/overlay.nix
