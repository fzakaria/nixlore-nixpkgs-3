From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules.nix: provide detailed error locations
Date: Thu, 18 Jul 2019 12:48:19 +0000
Message-ID: <65024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65024
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a user makes a mistake in his/her `configuration.nix` an error used to look like this:
```
error: The option value `services.xserver.enable' in `/etc/nixos/configuration.nix' is not of type `boolean'.
(use '--show-trace' to show detailed location information)
```
After this change it will look like this
```
error: The option value `services.xserver.enable' in `/etc/nixos/configuration.nix:17:7' is not of type `boolean'.
(use '--show-trace' to show detailed location information)
```
This change uses `builtins.unsafeGetAttrPos` to extract the exact location of nixos configuration options.
Most cases of `<unknown-file>` will also disappear.

## Examples
`tests/hello.nix`:
```nix
{ config, lib, ... }: with lib; {
  options.hello = mkOption {
    type = types.str;
    default = "hi";
  };
}
```
`tests/wrongType.nix`:
```nix
{ ... }: {
  config.hello = 4;
}
```
`tests/redefinition.nix`:
```nix
{ config, lib, ... }: with lib; {
  options.hello = mkOption {
    type = types.bool;
    default = false;
  };
}
```
### Failing option check
```nix
(evalModules {
  modules = [
    ./tests/hello.nix
    ./tests/wrongType.nix
  ];
}).config.hello
```
Before
```shell
error: The option value `hello' in `/home/tom/nixpkgs/tests/wrongType.nix' is not of type `string'.
(use '--show-trace' to show detailed location information)
```
After
```shell
error: The option value `hello' in `/home/tom/nixpkgs/tests/wrongType.nix:2:3' is not of type `string'.
(use '--show-trace' to show detailed location information)
```
### Option redefinition
```nix
(evalModules {
  modules = [
    ./tests/hello.nix
    ./tests/redefinition.nix
  ];
}).config.hello
```
Before
```shell
error: The option `hello' in `/home/tom/nixpkgs/tests/hello.nix' is already declared in `/home/tom/nixpkgs/tests/redefinition.nix'.
```
After
```shell
error: The option `hello' in `/home/tom/nixpkgs/tests/hello.nix:2:3' is already declared in `/home/tom/nixpkgs/tests/redefinition.nix:2:3'.
```
### Inside imports
```nix
(evalModules {
  modules = [
    ./tests/hello.nix
    (import ./tests/wrongType.nix)
  ];
}).config.hello
```
Before
```shell
error: The option value `hello' in `<unknown-file>' is not of type `string'.
(use '--show-trace' to show detailed location information)
```
After
```shell
error: The option value `hello' in `/home/tom/nixpkgs/tests/wrongType.nix:2:3' is not of type `string'.
(use '--show-trace' to show detailed location information)
```
## Issues

### `mkIf` and friends
The wrappers `mkIf`, `mkOverride` and `mkOrder` (also `mkForce` and `mkDefault`) will lose this information.
Here the `unsafeGetAttrPos` returns `null`. In this case it reverts back to the old behavior.
For some reason however, `mkMerge` appears to work work correctly.

`tests/issue.nix`:
```nix
{ lib, ...}: with lib; {
  config = mkIf true {
    hello = 4;
  };
}
```
This results in:
```shell
error: The option value `hello' in `/home/tom/nixpkgs/tests/issue.nix' is not of type `string'.
(use '--show-trace' to show detailed location information)
```
However if we use `mkIf` like this
```nix
{ lib, ...}: with lib; {
  config = {
    hello = mkIf true 4;
  };
}
```
It works fine:
```shell
error: The option value `hello' in `/home/tom/nixpkgs/tests/issue.nix:3:5' is not of type `string'.
(use '--show-trace' to show detailed location information)
```
This is an issue for the NixOs modules as many of them use `config = mkIf enable {`
An user's `configuration.nix` wont have this problem most of the time.

### Performance
I did notice that `builtins.unsafeGetAttrPos` will be called for every configuration definition. This will have an impact on the evaluation performance.
The evaluation time went up by around 0.3 seconds after a very quick and dirty `time nixos-rebuild build` and `time nix-instantiate '<nixpkgs/nixos> -A config.system.build.toplevel`
I don't know if it is possible to just call `builtins.unsafeGetAttrPos` on the failing options. As I don't think that nix will nix hold on to this information.

## Conclusion
I am myself not sure if the benefits outweigh the costs.
Hopefully someone will look at this and come up with a better solution.
Let me know what you think in the comments.

## Related Issues
https://github.com/NixOS/nixpkgs/issues/15417

cc @edolstra and @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65024
base-commit: c51cbfdfbc948158f930894ad63775e007432f55
