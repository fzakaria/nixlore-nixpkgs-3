From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HAProxy and Lua integration not working quite right
Date: Sat, 30 Sep 2017 13:38:05 +0000
Message-ID: <29624.c333309162@nixpkgs.nixlore.dev>
In-Reply-To: <29624@nixpkgs.nixlore.dev>
References: <29624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29624#issuecomment-333309162
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A thing which just came to my mind: @purefn are you on the current 17.03 channel? As far as i can see it, this version of haproxy does not come with LUA support. (`haproxy -vv` should not mention LUA!)

You can compile your own version of haproxy with the following override:
``` nix
    nixpkgs.config.packageOverrides = pkgs : rec {
      haproxy = pkgs.haproxy.overrideDerivation (oldAttrs : {
        buildInputs = oldAttrs.buildInputs ++ [pkgs.lua5_3];
        preConfigure = oldAttrs.preConfigure + ''makeFlags+=" USE_LUA=yes LUA_LIB=${pkgs.lua5_3}/lib LUA_INC=${pkgs.lua5_3}/include"'';
      });
    }
```

Does this help?
