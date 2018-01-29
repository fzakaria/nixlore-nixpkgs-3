From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.0.8 -> 4.1.1
Date: Mon, 29 Jan 2018 10:18:22 +0000
Message-ID: <34367.rc164386079@nixpkgs.nixlore.dev>
In-Reply-To: <34367.rc164318342@nixpkgs.nixlore.dev>
References: <34367@nixpkgs.nixlore.dev> <34367.rc164318342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34367#discussion_r164386079
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/pdns-recursor/default.nix b/pkgs/servers/dns/pdns-recursor/default.nix
> @@ -1,28 +1,25 @@
> [...]
> +    sha256 = "0srrw726qpwg69v75dwbxab9hk73x1wia4rcnmf7g5qr2k3h7swg";
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [
>      boost openssl systemd
> -  ] ++ optional enableLua [ lua luajit ]
> -    ++ optional enableProtoBuf protobuf;

Well, I didn't know that. I tried building it with lua only and it succeeds but not with luajit.

lua only:
```
checking whether we will be linking in LuaJIT... no
checking whether we will be linking in Lua... auto
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... yes
checking for chosen LUA... lua
checking lua.hpp usability... yes
checking lua.hpp presence... yes
checking for lua.hpp... yes
[...]
```

luajit only:
```
checking whether we will be linking in LuaJIT... no
checking whether we will be linking in Lua... auto
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for LUA... no
checking for chosen LUA... not found
configure: error: Neither Lua nor LuaJIT found, Lua support is not optional
```
It seems it can't detect it.
