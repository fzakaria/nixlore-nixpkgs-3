From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant `port` doesn't do anything unless `config` is set
Date: Fri, 13 Mar 2020 08:47:31 +0000
Message-ID: <82076.c598613430@nixpkgs.nixlore.dev>
In-Reply-To: <82076@nixpkgs.nixlore.dev>
References: <82076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82076#issuecomment-598613430
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue with the following test. The test hangs while waiting for the port. I see the issue, which is caused primarily by the `configuration.yaml` file only being overwritten when `cfg.config != null`. 

```
# nixos/tests/home-assistant-bug.nix
# run with: nix-build nixos/tests/home-assistant-bug.nix
import ./make-test-python.nix ({ pkgs, ... }:
{
  name = "home-assistant";

  nodes = {
    hass =
      { pkgs, ... }:
      {
        services.home-assistant = {
          enable = true;
          port = 4000;
        };
      };
  };

  testScript = ''
    start_all()
    hass.wait_for_unit("home-assistant.service")
    with subtest("Check that Home Assistant's web interface and API can be reached"):
        hass.wait_for_open_port(4000)
        hass.succeed("curl --fail http://localhost:4000")
  '';
})
```
