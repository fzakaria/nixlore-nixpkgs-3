From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lua for sile
Date: Mon, 10 Feb 2020 17:04:25 +0000
Message-ID: <78565.rc377194300@nixpkgs.nixlore.dev>
In-Reply-To: <78565.patch.5513dd2c9088@nixpkgs.nixlore.dev>
References: <78565@nixpkgs.nixlore.dev> <78565.patch.5513dd2c9088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78565#discussion_r377194300
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -294,6 +294,9 @@ with super;
>      };
>    });
>  
> +  pulseaudio = super.pulseaudio.override({
> +    nativeBuildInputs = [ pkgs.pulseaudio pkgs.pkg-config ];

@teto sorry it took me a while to respond, I've been busy but I never forgot :). As for my baby `pulseaudio` Lua module. According to my tests, it wasn't built right - I get the following error when trying to require it:

```
/nix/store/9mfzwhpbjqz2b6l8vvmcflg6fhdjshzb-luajit-2.1.0-beta3/bin/lua: error loading module 'pulseaudio' from file 'pulseaudio.so':
        pulseaudio.so: cannot open shared object file: No such file or directory
stack traceback:
        [C]: at 0x0045c7e0
        [C]: in function 'require'
        (command line):1: in main chunk
        [C]: at 0x004061b0
```

I was wondering, why didn't you add to the overrides the make filags?, I mean these:

```suggestion
    nativeBuildInputs = [ pkgs.pulseaudio pkgs.pkg-config ];
    makeFlags = [
      "INST_LIBDIR=${placeholder "out"}/lib/lua/${lua.luaversion}"
      "INST_LUADIR=${placeholder "out"}/share/lua/${lua.luaversion}"
      "LUA_BINDIR=${placeholder "out"}/bin"
    ];
    preBuild = ''
      mkdir -p ${placeholder "out"}/lib/lua/${lua.luaversion}
    '';
```
