From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undocumented / impossible: override go modules
Date: Tue, 13 Dec 2022 20:09:15 +0000
Message-ID: <86349.c1349622686@nixpkgs.nixlore.dev>
In-Reply-To: <86349@nixpkgs.nixlore.dev>
References: <86349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86349#issuecomment-1349622686
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 Do you have a complete example for those of us who are still learning the language? :)
> 
> ```
>     zabbix-overlay =
>       (self: super: super.zabbix.agent2.overrideAttrs (
>             let
>               version = "5.4.11";
>               src = super.fetchurl {
>                 url = "https://cdn.zabbix.com/zabbix/sources/oldstable/5.4/zabbix-5.4.11.tar.gz";
>                 sha256 = "sha256-mxEsUFlnDB8MHWX6zWZaETNzNW6ut9ro28hXGG490kQ=";
>               };
>             in
>             rec {
>               name = "zabbix.agent2";
>               inherit src;
>               go-modules = (self.buildGoModule {
>                 inherit name src;
>                 vendorSha256 = "sha256-4Z4Fgv9zmAwp3tEvHj8yLOWkFY/zFz5VfehSWCuIUcI=";
>               }).go-modules;
>             }
>         )
>       );
> ```
> 
> I'm getting an infinite loop here.

Try packageOverrides instead to avoid infinite recursions due the overlay.
