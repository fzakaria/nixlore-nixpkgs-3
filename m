From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers break if you have password file on a non-root partition
Date: Sun, 12 Nov 2017 16:23:37 +0000
Message-ID: <4990.c343748619@nixpkgs.nixlore.dev>
In-Reply-To: <4990@nixpkgs.nixlore.dev>
References: <4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4990#issuecomment-343748619
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ rg switch-to nixos/tests 
nixos/tests/nat.nix
104:        $router->succeed("${routerDummyNoNatClosure}/bin/switch-to-configuration test 2>&1");
109:        $router->succeed("${routerClosure}/bin/switch-to-configuration test 2>&1");

nixos/tests/taskserver.nix
105:    switchToNewServer = "${newServerSystem}/bin/switch-to-configuration test";

nixos/tests/nginx.nix
60:    $webserver->succeed("${webserver_new}/bin/switch-to-configuration test");
66:    $webserver->fail("${webserver_invalid}/bin/switch-to-configuration test");

nixos/tests/radicale.nix
65:      in "${newSystem}/bin/switch-to-configuration test";

nixos/tests/containers-restart_networking.nix
81:      $client->succeed("${eth1_bridged}/bin/switch-to-configuration test >&2");
92:    #  $client->succeed("${eth1_rstp}/bin/switch-to-configuration test >&2");
104:      $client->succeed("${originalSystem}/bin/switch-to-configuration test >&2");

nixos/tests/containers-reloadable.nix
56:    $client->succeed("${c1System}/bin/switch-to-configuration test >&2");
60:    $client->succeed("${c2System}/bin/switch-to-configuration test >&2");

nixos/tests/firewall.nix
62:    $walled->succeed("${newSystem}/bin/switch-to-configuration test 2>&1" .
```
