From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: infinite recursion
Date: Sun, 08 Oct 2017 11:52:49 +0000
Message-ID: <30190.c335001420@nixpkgs.nixlore.dev>
In-Reply-To: <30190@nixpkgs.nixlore.dev>
References: <30190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30190#issuecomment-335001420
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you might as well set it in the NIX_PATH or with the -I option as such ...

that is very cool, too. but using a environment variable is so tricky in handling this issue. and for everyone wanting to add nix files dynamically this is going to be a issue.

> As @danbst already replied on stack overlflow, there is no way for using an option to remove a module. Or to be more precise, it is possible, but not acceptable within NixOS, and as such no.

i don't want to remove a module or change any existing one. **instead i need to use the module system because of the typing checks, default value completion and meaningfull error messages** and that is why i'm doing:

```
let
  extraConfigsDir = "/var/lib/nixcloud/reverse-proxy/extraConfigs";
in
...
filesToLoad = if (builtins.pathExists extraConfigsDir) then   
  attrNames (filterAttrs (k: v: v == "regular") (builtins.readDir extraConfigsDir))
else 
  [];
configsFromPath = map (el: (extraConfigsDir + ("/" + el) )) filesToLoad;
# use the nix module system to have type validation and inherit meaningful default values for options which are not set explicitly
toModule = x: ({ config, pkgs, lib, ... }: {
  options = {};
  config.nixcloud.reverse-proxy.extraMappings = x;
});
```

and later:
```
imports = fold (el: c: c ++ [(toModule (import el))]) [ ../../../modules ] configsFromPath;
```

which part of the module system would we have to extend to make this work? the most comforting way would be to read the path name from a `lib.mkOption` i guess.

thanks for your help! really appreciated!
