From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: httpd.enablePHP option force PHP version
Date: Thu, 03 Sep 2015 01:38:15 +0000
Message-ID: <9623.c137297175@nixpkgs.nixlore.dev>
In-Reply-To: <9623@nixpkgs.nixlore.dev>
References: <9623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9623#issuecomment-137297175
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In configuration.nix you can change the default PHP version with an override:

```
  nixpkgs.config = {
    packageOverrides = {
      php = pkgs.php54;
    };
  };
```
