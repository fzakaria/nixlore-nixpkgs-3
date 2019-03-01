From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: command-not-found fails to suggest correct output to install
Date: Fri, 01 Mar 2019 13:26:24 +0000
Message-ID: <56576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56576
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ dig
The program ‘dig’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.bind

$ nix-shell -p bind --run "dig"
/tmp/nix-shell-31821-0/rc: line 1: dig: command not found
```

The problem is that dig binary is in `dnsutils` output.

Now, this can be fixed two ways:

# a) teach command-not-found about outputs

This would possibly need to extend narindex with information from what output are files coming from, so that it can suggest what output to use.

# b) restrict stdenv to contain `bin/` only in $out or $bin outputs

# Pros/Cons 

- (b) might mean we have to fix many derivations to comply
- if any of the packages need to exclude enforcement in (b) - for example due to closure size, they would again break command-not-found
- (b) does make things more consistent and predictable for humans

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56576
