From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Wed, 15 Aug 2018 22:31:00 +0000
Message-ID: <44601.c413359503@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-413359503
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp I like your suggestion. An additional advantage of having an explicit option for each plugin is that we can use it to add additional options per plugin. So we could use a scheme like for example:

```nix
{ pkgs, ... }: {
   services.postgresql.packages = pkgs.postgresql10Packages;
   services.postgresql.plugins.postgis = {
     enable = true;
     ... additional postgis options ...
   };
}
```

@thoughtpolice would this work for you?
