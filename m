From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: NFS
Date: Wed, 28 Sep 2016 10:08:08 +0000
Message-ID: <13278.c250126239@nixpkgs.nixlore.dev>
In-Reply-To: <13278@nixpkgs.nixlore.dev>
References: <13278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13278#issuecomment-250126239
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkdir` /export`isn't necessacry.`mount` creates this directory. 

`fileSystems.NAME.options` is now a list of strings, not a single string. 

Firewall-Config is useful, if `networking.firewall.enable = true` is set:

```
  services.nfs.statdPort = 4000;
  services.nfs.lockdPort = 4001;
  networking.firewall.allowedTCPPorts = [ 2049 111 4000 4001 ];
  networking.firewall.allowedUDPPorts = [ 2049 111 4000 4001 ];
```

Sample Configuration: 

```
{ config, pkgs, ... }:

{
  fileSystems."/nfs4exports/storage" = { 
    device = "/storage";
    options = [ "bind" ];
  };
  fileSystems."/nfs4exports/storage2" = { 
    device = "/storage2";
    options = [ "bind" ];
  };
    fileSystems."/nfs4exports/demoreadonly" = { 
    device = "/storage/demoreadonly";
    options = [ "bind" ];
  };

  services.nfs.server.enable = true;
  services.nfs.statdPort = 4000;
  services.nfs.lockdPort = 4001;
  services.nfs.server.exports = ''
  /nfs4exports          192.168.0.0/24(rw,fsid=0,no_subtree_check) 
  /nfs4exports/storage      192.168.0.0/24(rw,nohide,insecure,no_subtree_check) 
  /nfs4exports/storage2 192.168.0.0/24(rw,nohide,insecure,no_subtree_check) 
  /nfs4exports/demoreadonly     192.168.0.133(ro,nohide,insecure,no_subtree_check)
  '';

  networking.firewall.allowedTCPPorts = [ 2049 111 4000 4001 ];
  networking.firewall.allowedUDPPorts = [ 2049 111 4000 4001 ];
}
```
