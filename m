From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Sat, 02 Mar 2019 21:26:38 +0000
Message-ID: <56720.c468961879@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-468961879
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And also, this supports the quirks like:
```
      ensureUsers = [
          { name = "superuser";
            ensurePermissions = { "ALL TABLES IN SCHEMA public" = "ALL PRIVILEGES"; };
          }
      ];
```
Maybe add as example?
