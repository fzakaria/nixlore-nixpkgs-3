From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] riot-web: make package configurable
Date: Sat, 03 Mar 2018 21:28:38 +0000
Message-ID: <36265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36265
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make `riot-web` more easy to configure for eg. a NixOS install: having a configured `riot-web` vhost becomes a matter of:
```nix
{
  services.nginx.virtualHosts."riot.example.org" = {
    enableACME = true; forceSSL = true;
    root = pkgs.riot-web.override {
      config = ''
        { the config.json contents }
      '';
    };
  };
}
```

cc @bachp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36265
base-commit: a381e988babab6f22b35601dcddf91d295f7550d
