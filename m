From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Thu, 25 Jul 2019 15:00:18 +0000
Message-ID: <63799.c515079899@nixpkgs.nixlore.dev>
In-Reply-To: <63799@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#issuecomment-515079899
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes:
```
$ nix-instantiate nixos --arg configuration '
   { boot.isContainer = true; 
     imports = [ 
       { users.users.someuser.isSystemUser = true; } 
       { users.users.someuser.isSystemUser = true; }  
   ]; }' -A system
```
the idea is that if we assign same option same value, it would be merged correctly. It won't work only for `types.unique` type AFAIK.
