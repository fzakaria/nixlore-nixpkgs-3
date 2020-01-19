From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 19 Jan 2020 22:03:41 +0000
Message-ID: <77578.c576052364@nixpkgs.nixlore.dev>
In-Reply-To: <77578@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#issuecomment-576052364
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully generated certificates for my laptop through the RFC2136 plugin against Knot using CNAMES into another zone.

One nit was that the acme-foo.example.com.service unit didn't start directly after rebuild.

Example setup
### Client
```nix
{
  security.acme = {
    email = "me@example.com";
    acceptTerms = true;
    certs = {
      "foo.example.com" = {
        extraDomains = {
          "foo.bar.example.com" = null;
        };
        keyType = "ec384";
        dnsProvider = "rfc2136";
        credentialsFile = /run/keys/acme-example.com.env;
      };
    };
  };
}
```
```sh
RFC2136_NAMESERVER=ns1.example.com
RFC2136_TSIG_ALGORITHM=hmac-sha256.
RFC2136_TSIG_KEY=foo
RFC2136_TSIG_SECRET="changeme"
LEGO_EXPERIMENTAL_CNAME_SUPPORT=1
```
### Server

Created the following records:
```dns
foo.example.com CNAME foo.example.com._acme.example.com.
foo.bar.example.com CNAME foo.example.com._acme.example.com.
```
And spun up Knot like this:
```nix
{ pkgs, lib, ... }:
let
  zones = {
    "_acme.example.com" = ''
      @	SOA ns1.example.com. devnull.example.com. 00000000 86400 7200 3600000 172800
      @ NS ns1.example.com.
      @ A 192.0.0.1
    '';
  };

  zoneFiles = lib.mapAttrsToList (name: zonedata: (pkgs.writeTextDir "${name}.zone" zonedata)) zones;
  zoneDir = pkgs.buildEnv {
    name = "zonefiles";
    paths = zoneFiles;
  };

in {
  services.knot = {
    enable = true;
    extraArgs = [ "-v" ];
    extraConfig = ''
      server:
        listen: 192.0.0.1@53
        listen: 2001:db8::1@53

      log:
        - target: syslog
          any: debug

      template:
        - id: default
          storage: ${zoneDir}
          dnssec-signing: on
          zonefile-sync: -1
          zonefile-load: difference
          journal-content: changes
          journal-db: /var/lib/knot/journal
          kasp-db: /var/lib/knot/kasp
          timer-db: /var/lib/knot/timer

      key:
        - id: foo
          algorithm: hmac-sha256
          secret: changeme

      acl:
        - id: foo
          key: foo
          action: update
          update-owner: name
          update-owner-match: equal
          update-owner-name: [foo.example.com._acme.example.com]
          update-type: [TXT]

      zone:
        - domain: _acme.example.com
          file: _acme.example.com.zone
          acl: [foo]
    '';
  };
}
```
