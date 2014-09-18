From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add recursive directory substitution support to substituteAll
Date: Thu, 18 Sep 2014 14:48:10 +0000
Message-ID: <4145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4145
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows, for instance, to write complex modular configuration files with substitutions and then use them as such (for nginx):

```
services.nginx.config = let
    configs = pkgs.substituteAll {
      src = ./nginx;

      nginx = pkgs.nginx;
      inherit phpfpm_sock;
    };
  in "include ${configs}/nginx.conf;";
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4145
base-commit: 1f284665fa0fd944d331d844f3e3a10ef351a876
