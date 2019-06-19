From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Wed, 19 Jun 2019 18:01:19 +0000
Message-ID: <63108.c503667274@nixpkgs.nixlore.dev>
In-Reply-To: <63108@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#issuecomment-503667274
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR error work luadbi
```
prosody[1399]: sql: Error in SQL transaction: ...j29z9mdhbm4j-lua5.2-luadbi-0.7.2-1/share/lua/5.2/DBI.lua:53: Cannot load driver MySQL. Available drivers are: (None)
prosody[1399]: storage_sql: Unable to read from database accounts store for lafiel: ...j29z9mdhbm4j-lua5.2-luadbi-0.7.2-1/share/lua/5.2/DBI.lua:53: Cannot load driver MySQL. Available drivers are: (None)
```
Variant with 
```
  nixpkgs.overlays = [
    (self: super: {
      prosody = super.prosody.override {
        withDBI = true;
        withExtraLibs = [ pkgs.luaPackages.luadbi-mysql ];
      };
    })
  ];
```
not worked
