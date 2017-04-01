From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME breaks in 17.03 stable
Date: Sat, 01 Apr 2017 12:07:34 +0000
Message-ID: <24529.c290916092@nixpkgs.nixlore.dev>
In-Reply-To: <24529@nixpkgs.nixlore.dev>
References: <24529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24529#issuecomment-290916092
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the question is where `User=nginx` comes from.

[`acme.nix` defines:](https://github.com/NixOS/nixpkgs/blob/0c041520/nixos/modules/security/acme.nix#L30)

```nix
      user = mkOption {
        type = types.str;
        default = "root";
        description = "User running the ACME client.";
      };
```

I haven't figured out yet where that gets set to nginx; in my settings, I use:

```nix
    services.nginx = {
      enable = true;
      recommendedGzipSettings = true;
      recommendedOptimisation = true;
      recommendedProxySettings = true;
      recommendedTlsSettings = true;
      virtualHosts."myhost.example.com" = {
        enableACME = true;
        forceSSL = true;
        locations."/".proxyPass = "http://127.0.0.1:8080";
      };
    };
```
