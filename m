From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 13 Apr 2020 12:37:24 +0000
Message-ID: <82920.c612881096@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-612881096
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This MR comment stream is pretty long, but I can confirm that this works.
 
It would be nice if the jitsi p2p stuff had a clear path to make it work, but I think this MR is good to go and awesome!

If anyone wants to get their jitsi instance to do p2p, here is what I did to make it this work, as there is a lot of moving parts. But it was possible to get it working without any modifications to this MR.

```
  security.acme = {
    email = "acme@example.com";
    acceptTerms = true;
    certs = {
      ${config.services.coturn.realm} = {
        postRun = "systemctl restart coturn.service";
        user = "turnserver";
        group = "turnserver";
        webroot = "/var/lib/acme/acme-challenges";
      };
    };
  };

  services.nginx = {
    enable = true;
    recommendedProxySettings = true;
    virtualHosts."default.example.com" = {
      default = true;
      root = "/var/lib/acme/acme-challenges";
    };
    virtualHosts."meet.example.com" = {
      enableACME = true;
      forceSSL = true;
    };
  };


  services.coturn = rec {
    enable = true;
    no-cli = true;
    no-tcp-relay = true;
    min-port = 49000;
    max-port = 50000;
    use-auth-secret = true;
    static-auth-secret = "REDACTED";
    realm = "turn.example.com";
    cert = "${config.security.acme.certs.${realm}.directory}/full.pem";
    pkey = "${config.security.acme.certs.${realm}.directory}/key.pem";
    extraConfig = ''
      # for debugging
      verbose
      # ban private IP ranges
      denied-peer-ip=10.0.0.0-10.255.255.255
      denied-peer-ip=192.168.0.0-192.168.255.255
      denied-peer-ip=172.16.0.0-172.31.255.255
      denied-peer-ip=127.0.0.0-127.255.255.255
      denied-peer-ip=224.0.0.0-224.255.255.255
      denied-peer-ip=255.255.255.255-255.255.255.255
    '';
  };

  services.prosody.extraConfig = ''
    turncredentials_secret = "${config.services.coturn.static-auth-secret}";
    turncredentials_port = 3478;
    turncredentials_ttl = 3600;
    turncredentials = {
      { type = "stun", host = "${config.services.coturn.realm}" },
      { type = "turn", host = "${config.services.coturn.realm}", port = 5349},
      { type = "turns", host = "${config.services.coturn.realm}", port = 5349, transport = "tcp" }
    }
  '';
  services.prosody.extraPluginPaths = [ "/etc/prosody/plugins" ];
  services.prosody.extraModules = [ "turncredentials" ];

  services.jitsi-meet = {
    enable = true;
    hostName = "meet.example.com";
    videobridge.openFirewall = true;
    config = {
      useStunTurn = true;
      p2p = {
        enabled = true;
        preferH264 = true;
        useStunTurn = true; #, // Using Turn for p2p connections
        stunServers = [
          { urls = "stun:${config.services.coturn.realm}:3478"; }
          { urls = "stun:stun.l.google.com:19302"; }
          { urls = "stun:stun1.l.google.com:19302"; }
          { urls = "stun:stun2.l.google.com:19302"; }
        ];
      };
    };
  };
```
