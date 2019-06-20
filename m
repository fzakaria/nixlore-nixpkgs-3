From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Thu, 20 Jun 2019 01:22:37 +0000
Message-ID: <63108.c503803744@nixpkgs.nixlore.dev>
In-Reply-To: <63108@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#issuecomment-503803744
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin I've opened a PR to fix that. In the mean-time, you could work-around it with e.g.: 
```nix
{
  nixpkgs.overlays = [
    (self: super: {
      prosody = super.prosody.override {
        withDBI = true;
        withExtraLibs = [
          (super.luaPackages.luadbi-mysql.override({
            extraVariables = ''
              MYSQL_INCDIR='${super.mysql.connector-c}/include/mysql';
              MYSQL_LIBDIR='${super.mysql.connector-c}/lib/mysql';
            '';
          }))
        ];
      };
    })
  ];
}
```
