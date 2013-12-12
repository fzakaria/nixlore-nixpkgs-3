From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add shellinabox
Date: Thu, 12 Dec 2013 00:29:34 +0000
Message-ID: <1360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1360
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add shellinabox.

Currently I run this with the following service. Should I add this into nixos/modules/services/web-servers/shellinabox.nix  Add some options for the configuration? If yes, what are some good examples to crib off of?

 systemd.services = {
      shellinaboxd = {
        description = "shellinabox web server.";
        path = [ pkgs.shellinabox pkgs.openssh];
        script = ''shellinaboxd --css ${pkgs.shellinabox}/share/doc/shellinabox/white-on-black.css --no-beep --disable-ssl  --localhost-only -s /:SSH'';
        wantedBy = [ "multi-user.target" ];
        requires = [ "network.target" ];
      };
    };

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1360
base-commit: 3e06d3da1db823a598925aee0f94180bbff73029
