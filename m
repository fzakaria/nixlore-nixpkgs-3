From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sun, 10 Mar 2019 13:04:34 +0000
Message-ID: <57123.c471292696@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-471292696
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, sure, but it works the same on master and I don't see how this can be fixed using the current NixOS modules infra, if you don't specify `file` nor import the module via a path so that `evalModules` would set `file` for you it will be a "best guess", so to say.

```
{
    module1 = {
        _file = "module at ${__curPos.file}:${toString __curPos.line}";
        config = {
            error = true;
        };
    };

    module2 = {
        _file = "module at ${__curPos.file}:${toString __curPos.line}";
    };
}
```
```
nix-repl> evalModules { modules = [ (import ../simple-2-modules.nix) ]; }
{ config = «error: The option `error' defined in `module at /home/danbst/dev/simple-module-generator.nix:3' does not exist.»; options = { ... }; }
```

But I see now that `key` and `_file` are not public module interface, nowhere in manual is said that you can use anonymous modules and should set key/_file explicitly. I'd vote for at least release notes then.
