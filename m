From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Mon, 06 Mar 2017 06:57:39 +0000
Message-ID: <23431.c284317141@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-284317141
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying this now:

```
[jack@needle:nixos]$ cat tests/bind.nix
import ./make-test.nix {
  name = "bind";

  nodes = {
    master =
      { pkgs, config, ... }:

      {
        services.bind.enable = true;
        services.bind.cacheNetworks = [ "127.0.0.0/8" ];
      };
  };

  testScript = ''
    startAll;

    $master->waitForUnit("bind");
    $master->succeed("host nixos.org");
  '';
}
```
