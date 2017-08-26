From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-web: init at 0.12.2
Date: Sat, 26 Aug 2017 13:41:19 +0000
Message-ID: <28585.c325128647@nixpkgs.nixlore.dev>
In-Reply-To: <28585@nixpkgs.nixlore.dev>
References: <28585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28585#issuecomment-325128647
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb But the default config is fully functional an might be enough in many cases.

In order to provide a custom config I'm currently using it like this with nginx:
```
 services.nginx = {
    enable = true;
    virtualHosts = {
      "chat.example.com" = {
        root = pkgs.riot-web;
        locations."/config.json" = {
          alias = (pkgs.writeText "config.json" ''<YOUR CONFIG HERE>'');
        };
     };
 };
```
I'm planing to integrate this with the matrix-synapse service in order to replace the no longer supported matrix client that is currently installed with it.
