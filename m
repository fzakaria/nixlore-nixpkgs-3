From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosquitto service default config is insecure
Date: Sat, 04 Dec 2021 18:47:32 +0000
Message-ID: <27130.c986075006@nixpkgs.nixlore.dev>
In-Reply-To: <27130@nixpkgs.nixlore.dev>
References: <27130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27130#issuecomment-986075006
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone interested, this is how a `completely unsecure` configuration for Mosquitto looks like on 21.11 with the rewritten mosquitto module:

```
{
  networking.firewall.allowedTCPPorts = [ 1883 ];
  services.mosquitto = {
    enable = true;
    persistence = false;
    settings.max_keepalive = 60;
    listeners = [
      {
        port = 1883;
        omitPasswordAuth = true;
        users = {};
        settings = {
          allow_anonymous = true;
        };
        acl = [ "topic readwrite #" "pattern readwrite #" ];
      }
    ];
  };
}
```

thanks to @schuelermine on https://matrix.to/#/#nix:nixos.org

Edit: closing this issue for now, as a lot has changed since 2017
