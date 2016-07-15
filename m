From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bash aliases set through module aren't escaped
Date: Fri, 15 Jul 2016 01:51:27 +0000
Message-ID: <16973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16973
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bash aliases defined with the `programs.bash.shellAliases` configuration option are defined [(1)](https://github.com/NixOS/nixpkgs/blob/2974b6f4c8224ab1097e9386d6b3a0d570f95531/nixos/modules/programs/bash/bash.nix#L33) in `/etc/bashrc` as —

``` bash
alias ${k}='${v}'
```

— where `${k}` and `${v}` (which are variables in Nix, not in Bash) correspond to, respectively, the keys and values of the attribute set that is the value of `programs.bash.shellAliases`.

No escaping is performed on these values, so if one uses the apostrophe character in an alias defined in `programs.bash.shellAliases`, such as —

```
programs.bash.shellAliases = {
  "foo" = "foo --bar='baz qux'";
}
```

— then the `bash` module will emit the following problematic line in `/etc/bashrc` —

``` bash
alias foo='foo --bar='baz qux''
```

— which is equivalent to —

``` bash
alias foo='foo --bar=baz' qux
```

— which first defines an alias `foo`, then queries the alias `qux`. No such alias exists, so "bash: alias: qux: not found" is printed each time one starts an interactive Bash instance.
### Steps to reproduce

Use `programs.bash.shellAliases` to define an alias containing an apostrophe, as above.
## Technical details
- System: NixOS `16.09pre85931.125ffff (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre85931.125ffff"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16973
