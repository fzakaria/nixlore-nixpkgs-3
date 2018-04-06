From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: make extensible
Date: Fri, 06 Apr 2018 17:22:05 +0000
Message-ID: <38522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the lib fixed point to be extended with

```nix
myLib = lib.extend (self: super: {
  foo = "foo";
})
```

With this it's possible to have the new modified lib attrset available to all
modules when using evalModules

```nix
myLib.evalModules {
  modules = [ ({ lib, ... }: {
    options.bar = lib.mkOption {
      default = lib.foo;
    };
  }) ];
}
```
=>
```nix
{ config = { bar = "foo"; ... }; options = ...; }
```

###### Motivation for this change
This will be useful for projects like @rycee [home-manager](https://github.com/rycee/home-manager) that use the module system themselves without the ability to modify `nixpkgs/lib` directly. Currently home-manager needs to [use](https://github.com/rycee/home-manager/blob/7c9278bd92a067832c421e79f25401a9791aaddd/modules/modules.nix#L93) the [prone to infinite recursion](https://github.com/rycee/home-manager/pull/160) lib module that just adds a `lib` option. Stuff like `with config.lib;` at the top of the file will give you infinite recursion in general though.

Another instance is @LnL7's [nix-darwin](https://github.com/LnL7/nix-darwin) which currently [imports its lib directly](https://github.com/LnL7/nix-darwin/blob/master/modules/launchd/default.nix#L3) in every file that needs it (which is what home-manager used previously).

@LnL7 @rycee @Profpatsch @edolstra @shlevy 

###### Things done

Other than running a few very basic commands like the one above I haven't tested this very well. But I'm 99% sure this can't break anything and is fully backwards compatible. Will test it more in a bit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38522
base-commit: 95ece9efe5104522ed024e3858d46f17bc6aaf16
