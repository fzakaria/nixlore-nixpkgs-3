From: "mikemckibben" <mikemckibben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: fixes dylib rpath on macos
Date: Thu, 16 Aug 2018 23:50:56 +0000
Message-ID: <45157.rc210773660@nixpkgs.nixlore.dev>
In-Reply-To: <45157.rc210748568@nixpkgs.nixlore.dev>
References: <45157@nixpkgs.nixlore.dev> <45157.rc210748568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45157#discussion_r210773660
X-GitHub-Login: mikemckibben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -24,37 +26,44 @@ let
> [...]
>  
>    installPhase = ''
>      mkdir -p "$out/"{bin,include,lib,"share/java","share/${name}/demo/"}
> -
>      install -Dm755 {sqlplus,adrci,genezi} $out/bin
> +    ${optionalString stdenv.isDarwin ''
> +      for exe in "$out/bin/"* ; do
> +        install_name_tool -add_rpath "$out/lib" "$exe"

The oracle instantclient binary zip sources are packaged as a flat structure and contain an RPATH relative to the executable (e.g. sqlplus, etc), so the embedded load commands don't find the associated libs when installed in the nix store under ./bin, ./lib tree structure. For example listing the `sqlplus` binary in the `instantclient-sqlplus-macos.x64-12.2.0.1.0-2.zip` source gives this:
```
$ otool -l sqlplus
Load command 12
          cmd LC_LOAD_DYLIB
      cmdsize 48
         name @rpath/libsqlplus.dylib (offset 24)
   time stamp 2 Wed Dec 31 17:00:02 1969
      current version 0.0.0
compatibility version 0.0.0
Load command 13
          cmd LC_LOAD_DYLIB
      cmdsize 56
         name @rpath/libclntsh.dylib.12.1 (offset 24)
   time stamp 2 Wed Dec 31 17:00:02 1969
      current version 0.0.0
compatibility version 0.0.0
Load command 14
          cmd LC_LOAD_DYLIB
      cmdsize 56
         name @rpath/libclntshcore.dylib.12.1 (offset 24)
   time stamp 2 Wed Dec 31 17:00:02 1969
      current version 0.0.0
compatibility version 0.0.0
Load command 15
          cmd LC_LOAD_DYLIB
      cmdsize 48
         name @rpath/libnnz12.dylib (offset 24)
   time stamp 2 Wed Dec 31 17:00:02 1969
      current version 0.0.0
compatibility version 0.0.0
Load command 18
          cmd LC_RPATH
      cmdsize 32
         path @executable_path/ (offset 12)
```

I would have thought `fixDarwinDylibNames` would work on executables similar to how `autoPatchelfHook` works, but digging into the source reveals that function only works on `*.dylib` files. Adding the call to `install_name_tool` was the only way I could get the `sqlplus` and other executables to run without having to mess around with setting the LD_LIBRARY_PATH or DYLD_LIBRARY_PATH in the environment. I am definitely a nix newb, so I'm not sure if there is a different function than `fixDarwinDylibNames` that works like `autoPatchelfHook`. I couldn't find anything in the standard nixpkgs setup-hooks.
