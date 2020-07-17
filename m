From: "jazmit" <jazmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql.initialScript appears to be broken
Date: Fri, 17 Jul 2020 21:25:28 +0000
Message-ID: <5227.c660344231@nixpkgs.nixlore.dev>
In-Reply-To: <5227@nixpkgs.nixlore.dev>
References: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227#issuecomment-660344231
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my `default.nix` file for for the container.  Nixos channel is 20.03.
````
with (import <nixos> {});
{
  networking.firewall.allowedTCPPorts = [ 22 80 ];
  services.sshd.enable = true;
  services.mysql = {
    enable = true;
    package = pkgs.mysql57;
    initialDatabases = [ { name = "testdb"; } ];
    initialScript = ./setup-mysql-users.sql; 
  };
}
````

I'm running `nixos-container create db --config-file default.nix`
