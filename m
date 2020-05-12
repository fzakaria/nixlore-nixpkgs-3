From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: /var/spool/nginx/proxy_temp/2/03/0000000032" failed (13: Permission denied)
Date: Tue, 12 May 2020 20:01:44 +0000
Message-ID: <87698.c627562343@nixpkgs.nixlore.dev>
In-Reply-To: <87698@nixpkgs.nixlore.dev>
References: <87698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87698#issuecomment-627562343
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a nixos test file:

```nix
import ./make-test-python.nix ({ pkgs, ... }: {
  name = "nginx-issue-87698";

  nodes = {
    webserver = { pkgs, lib, ... }: {

      services.nginx = {
        enable = true;
        enableReload = true;

        virtualHosts = {
          "default" = {
            default = true;
            locations."/" = {
              proxyPass = "https://google.com";
              extraConfig = ''
          proxy_store on;
          '';
            };
          };
        };
      };
    };
  };

  testScript = ''
    start_all()
    machine.wait_for_unit("nginx.service")

    machine.succeed(
      "curl http://localhost"
    )
  '';
})
```
