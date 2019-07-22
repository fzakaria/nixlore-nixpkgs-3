From: "bake" <bake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gitolite: Make directory readable for the group
Date: Mon, 22 Jul 2019 16:14:16 +0000
Message-ID: <63668.c513850839@nixpkgs.nixlore.dev>
In-Reply-To: <63668@nixpkgs.nixlore.dev>
References: <63668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63668#issuecomment-513850839
X-GitHub-Login: bake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, here is my basic example configuration.

```nix
# git.nix
{
  resources.sshKeyPairs.ssh-key = {};
  network.description = "Git server";
  webserver = {
    deployment.targetEnv = "digitalOcean";
    deployment.digitalOcean = {
      enableIpv6 = true;
      region = "fra1";
      size = "s-1vcpu-1gb";
    };
    imports = [ ./gitolite.nix ./gitweb.nix ];
  };
}
```

```nix
# gitolite.nix
{ config, ... }:

let
  cfg = config.services.gitolite;
in {
  services.gitolite = {
    enable = true;
    user = "git";
    group = "git";
    dataDir = "/home/git";
    adminPubkey = builtins.readFile ./id_rsa.pub;
    extraGitoliteRc = ''
      $RC{UMASK} = 0027;
    '';
  };
  systemd.services."gitolite-init".script = ''
    chmod g+rx ${cfg.dataDir}
  '';
  networking.firewall.allowedTCPPorts = [ 22 ];
}
```

```nix
# gitweb.nix
{
  services.gitweb.projectroot = "/home/git/repositories";
  services.lighttpd.enable = true;
  services.lighttpd.gitweb.enable = true;
  users.users.lighttpd.extraGroups = [ "git" ];
  networking.firewall.allowedTCPPorts = [ 80 ];
}
```
